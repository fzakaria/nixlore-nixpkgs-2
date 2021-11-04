From: "mjlshen" <mjlshen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubebuilder/operator-sdk can't create API- go-1.16.9/share/go/src/net/cgo_linux.go:12:8: no such package located
Date: Thu, 04 Nov 2021 03:47:45 +0000
Message-ID: <142905.c960432582@nixpkgs.nixlore.dev>
In-Reply-To: <142905@nixpkgs.nixlore.dev>
References: <142905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142905#issuecomment-960432582
X-GitHub-Login: mjlshen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

operator-sdk uses cgo, which that error is complaining about, as long as you make gcc available in your setup that command will work!
