From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Thu, 08 Jul 2021 18:30:22 +0000
Message-ID: <90705.c876654300@nixpkgs.nixlore.dev>
In-Reply-To: <90705@nixpkgs.nixlore.dev>
References: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705#issuecomment-876654300
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the right default is to set it if a poppler-using application *and* X11 are included in the system, but I don't think there's an easy way to scan `environment.systemPackages` for poppler.
