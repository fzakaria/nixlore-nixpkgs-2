From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam does not run anymore
Date: Thu, 17 Sep 2020 10:04:30 +0000
Message-ID: <97234.c694132382@nixpkgs.nixlore.dev>
In-Reply-To: <97234@nixpkgs.nixlore.dev>
References: <97234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97234#issuecomment-694132382
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue as well - turns out Windows was the culprit. When accessing my root partition from Windows (using ext2fsd), it created a "System Volume Information" folder in `/`. Deleting it resolved this issue for me.
