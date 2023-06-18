From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.2.475 -> 1.3.450
Date: Sun, 18 Jun 2023 14:10:36 +0000
Message-ID: <228984.c1596163861@nixpkgs.nixlore.dev>
In-Reply-To: <228984@nixpkgs.nixlore.dev>
References: <228984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228984#issuecomment-1596163861
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MrTarantoga from my experience, the message that pandoc cannot find that template file means that quarto won't be able to compile any document. The checkmark in the output of `quarto check` is misleading, `quarto check` does return a positive error code for me.
