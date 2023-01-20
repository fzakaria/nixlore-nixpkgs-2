From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hatch check phase fail at build time
Date: Fri, 20 Jan 2023 12:16:38 +0000
Message-ID: <209358.c1398303116@nixpkgs.nixlore.dev>
In-Reply-To: <209358@nixpkgs.nixlore.dev>
References: <209358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209358#issuecomment-1398303116
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing on the source repository could be a better solution by stripping out every aliases.
```python
assert os.path.realpath(output_file.read_text().strip()) == os.path.realpath(sys.executable)
```
I'll open a pr later today.
