From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Fri, 14 Jul 2023 16:40:05 +0000
Message-ID: <243432.c1636109017@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1636109017
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same problem when I completely regenerate the `package-lock.json` instead of using `npm-lockfile-fix`.

Did you update the `npmDepsHash`? I just downloaded the diff from this PR and the hash was wrong on my system

After fixing the hash, the build still fails but that's due to missing type stubs for typescript
