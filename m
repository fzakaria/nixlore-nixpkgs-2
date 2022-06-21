From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 3.2.4.2 -> 3.2.5
Date: Tue, 21 Jun 2022 06:20:03 +0000
Message-ID: <168911.c1161312784@nixpkgs.nixlore.dev>
In-Reply-To: <168911@nixpkgs.nixlore.dev>
References: <168911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168911#issuecomment-1161312784
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  File "/private/tmp/nix-build-glances-3.2.5.drv-0/source/glances/programs.py", line 54, in processes_to_programs
    programs_dict[p[key]]['num_threads'] += p['num_threads']
TypeError: unsupported operand type(s) for +=: 'int' and 'NoneType'
```

psutil is returning a slightly different dictionary on mac than linux. Not related to NixOS
