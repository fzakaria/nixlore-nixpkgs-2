From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Sat, 06 Aug 2022 20:28:16 +0000
Message-ID: <185327.r1064346831@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#pullrequestreview-1064346831
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for having a look. This looks very similar to what I reached on my side. Sadly, on my linux it fails with https://gist.github.com/layus/abe0ecd417bd3a3de4de44da3eff583b

Seems to be because of 

```
/build/dafny-3.7.3/Source/DafnyRuntime/DafnyRuntime.csproj(47,5): error MSB3073: The command "./gradlew -q build" exited with code 126.
```

Where it tries to run gradle to package a small java app.
