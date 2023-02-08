From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: update to 3.0.1, update plugins and mail-receiver to latest versions
Date: Wed, 08 Feb 2023 17:35:02 +0000
Message-ID: <215244.c1422994630@nixpkgs.nixlore.dev>
In-Reply-To: <215244@nixpkgs.nixlore.dev>
References: <215244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215244#issuecomment-1422994630
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt this on master following @Ma27's suggestion.  Everything seems to run, but the tests do not pass, eventually generating messages like this forever:

```
discourse # curl: (35) OpenSSL/3.0.7: error:0200008A:rsa routines::invalid padding
discourse # curl: (35) OpenSSL/3.0.7: error:0200008A:rsa routines::invalid padding
discourse # curl: (35) OpenSSL/3.0.7: error:0200008A:rsa routines::invalid padding
discourse # curl: (35) OpenSSL/3.0.7: error:0200008A:rsa routines::invalid padding
discourse # curl: (35) OpenSSL/3.0.7: error:0200008A:rsa routines::invalid padding
```

It seems to work correctly when applied to the release-22.11 branch and I will be testing it more with that version.  I would be happy for more feedback!
