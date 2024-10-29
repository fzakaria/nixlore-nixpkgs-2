From: "teekennedy" <teekennedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Tue, 29 Oct 2024 19:26:07 +0000
Message-ID: <255783.c2445144545@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2445144545
X-GitHub-Login: teekennedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

K3s [v1.31.2+k3s1](https://github.com/k3s-io/k3s/releases/tag/v1.31.2%2Bk3s1), released on October 25th, includes local-path-provisioner v0.0.30, so graceful shutdown should be working with that version.
