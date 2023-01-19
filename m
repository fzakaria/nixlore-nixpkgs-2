From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hatch check phase fail at build time
Date: Thu, 19 Jan 2023 22:57:46 +0000
Message-ID: <209358.c1397718368@nixpkgs.nixlore.dev>
In-Reply-To: <209358@nixpkgs.nixlore.dev>
References: <209358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209358#issuecomment-1397718368
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```python
assert output_file.read_text().strip().lower() == sys.executable.lower()
```

I think for nixpkgs we don't particularly care that `sys.executable.lower()` has the version suffix, so we can patch, if needed?
