From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to use p11-kit for pkcs#11 modules
Date: Sat, 07 May 2022 19:30:32 +0000
Message-ID: <171978.c1120272075@nixpkgs.nixlore.dev>
In-Reply-To: <171978@nixpkgs.nixlore.dev>
References: <171978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171978#issuecomment-1120272075
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma the manual seems incorrect - I couldn't get to use `wrapFirefox`, had to use my 
```
firefox.override {
  extraPolciies = {
    …
  };
}
```

When trying to use the example in `doc/builders/packages/firefox.section.md` (only setting `extraPolicies`), it failed evaluation, as `browser.gtk3` didn't exist.

I don't want to document something I can't reproduce, and don't want to change the documentation to something that might be discouraged to use.

Can you take a look if you can get the example to build?

Happy to add a small section there afterwards.
