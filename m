From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkexec` always fails (exit code 127)
Date: Mon, 07 Jun 2021 18:25:43 +0000
Message-ID: <126026.c856162557@nixpkgs.nixlore.dev>
In-Reply-To: <126026@nixpkgs.nixlore.dev>
References: <126026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126026#issuecomment-856162557
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I not sure you what you can do about polkit from the derivation – you would not just want to include random polkit agent but instead, you would rely on user’s desktop environment having one installed globally. You can try adding `polkit_gnome` to `environment.systemPackages`.
