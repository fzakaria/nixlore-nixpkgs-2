From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin is missing pgrep and pkill
Date: Mon, 11 Oct 2021 11:40:26 +0000
Message-ID: <141157.c939950664@nixpkgs.nixlore.dev>
In-Reply-To: <141157@nixpkgs.nixlore.dev>
References: <141157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141157#issuecomment-939950664
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, I haven't run into any problems related to pgrep/pkill missing. The linked PR (#141159) seems to say pkill builds but hangs. That sounds like a bad thing to run into down the line, an error about the command being missing would be better than an obscure timeout due to something hanging.

@uri-canva, do you know more about this, do these commands actually provide some headers I *am* missing or something?
