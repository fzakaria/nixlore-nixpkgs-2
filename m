From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash not found when running nextflow project in NixOs
Date: Wed, 07 Sep 2022 22:39:57 +0000
Message-ID: <188221.c1239979110@nixpkgs.nixlore.dev>
In-Reply-To: <188221@nixpkgs.nixlore.dev>
References: <188221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188221#issuecomment-1239979110
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could actually package the nextflow executable in a FHS environment and specify the `runScript` parameter as "nextflow". I might hack something together tomorrow.
