From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Thu, 18 Nov 2021 12:18:51 +0000
Message-ID: <141650.c972814858@nixpkgs.nixlore.dev>
In-Reply-To: <141650@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#issuecomment-972814858
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat /nix/store/f92a3c6l5pcf860l26y6qs82f2w0i38g-unit-script-agate-start/bin/agate-start
#!/nix/store/svxmj4xahyjqq4lciisvgi1fwl5bxpdd-bash-5.1-p8/bin/bash -e
exec /nix/store/ix465v5f849d2zbymxx8ncf241700c65-agate-3.1.0/bin/agate '--content' '/path/to/gemini' '--certs' '/path/to/certs' '--addr' '0.0.0.0:1965' '--hostname' 'myhost.ru' ''
```
/path/to/gemini and /path/to/certs exist.
