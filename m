From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foliate: eBook viewer
Date: Tue, 05 Jan 2021 13:37:19 +0000
Message-ID: <108461.c754641004@nixpkgs.nixlore.dev>
In-Reply-To: <108461@nixpkgs.nixlore.dev>
References: <108461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108461#issuecomment-754641004
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started this here in my NUR repository: https://github.com/nagy/nur-packages/blob/foliate/pkgs/foliate/default.nix

However, I am getting this error when starting the binary:
```
(.com.github.johnfactotum.Foliate-wrapped:29964): Gjs-CRITICAL **: 14:31:50.457: JS ERROR: ImportError: No JS module 'main' found in search path
@/nix/store/ln5all7k93hpw1plxawq996r1rkiwvcs-foliate-2.5.0/bin/.com.github.johnfactotum.Foliate-wrapped:9:1


(.com.github.johnfactotum.Foliate-wrapped:29964): Gjs-CRITICAL **: 14:31:50.457: Script /nix/store/ln5all7k93hpw1plxawq996r1rkiwvcs-foliate-2.5.0/bin/.com.github.johnfactotum.Foliate-wrapped threw an exception
```

This might be, that the derivation right now does not install a `lib` directory. But I dont know how to fix it.
