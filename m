From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook contains unused code intended for optimisation
Date: Sun, 05 Dec 2021 16:09:19 +0000
Message-ID: <148547.c986257473@nixpkgs.nixlore.dev>
In-Reply-To: <148547@nixpkgs.nixlore.dev>
References: <148547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148547#issuecomment-986257473
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No kidding. ~16 hours for autoPatchelf to run :sweat_smile: 

```
[2021-12-04 14:32:55] automatically fixing dependencies for ELF files
...
[2021-12-05 06:12:03] autoPatchelfHook could not satisfy dependency libperl.so wanted by...
[2021-12-05 06:12:03] Add the missing dependencies to the build inputs or set ...
```
