From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: re-pack, switch from bash to go
Date: Fri, 20 Nov 2020 18:53:23 +0000
Message-ID: <90198.c731348887@nixpkgs.nixlore.dev>
In-Reply-To: <90198@nixpkgs.nixlore.dev>
References: <90198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90198#issuecomment-731348887
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be reverted? The project states:

> **NOTE**: The **stable** versions of `kubectx` and `kubens` are the Bash script implementations (i.e. the `./kubectx` and `./kubens` files below). Go-based implementations are still **unstable** and are work-in-progress.

The Go ones are pretty unstable, such as not looking for kubeconfig files in the correct location (https://github.com/ahmetb/kubectx/issues/254) making this change unusable.
