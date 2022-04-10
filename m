From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix hash mismatch for cuda=10.1 cudnn=7.6.5
Date: Sun, 10 Apr 2022 23:33:13 +0000
Message-ID: <168189.c1094410059@nixpkgs.nixlore.dev>
In-Reply-To: <168189@nixpkgs.nixlore.dev>
References: <168189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168189#issuecomment-1094410059
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh weird, do you know if upstream changed the file or was this just broken to begin with?

Don't know yet. It's not impossible that the hash slipped through in the redist PR.
I remember seeing some errors regarding old cudnn + cuda 10.1 in hercules before that I never checked
