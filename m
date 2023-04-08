From: "yashlala" <yashlala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium 111+ builds crashy under sway with output scale != 1
Date: Sat, 08 Apr 2023 22:18:12 +0000
Message-ID: <225277.c1500988072@nixpkgs.nixlore.dev>
In-Reply-To: <225277@nixpkgs.nixlore.dev>
References: <225277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225277#issuecomment-1500988072
X-GitHub-Login: yashlala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edrex I can confirm that. I can also confirm that there are no crashes with all outputs scaled to 3; there need to be _different_ scaling factors. Here's a link to the [Arch issue](https://bugs.archlinux.org/task/78149) I opened, where I record my findings.
