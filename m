From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Sat, 18 Jun 2022 00:01:58 +0000
Message-ID: <177962.c1159310908@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1159310908
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would try in the root of your unity project: `nix shell -p omnisharp-roslyn mono6 --run omnisharp`. It should load all the projects without errors.

Nope, same errors, along the lines of:
```
{"Event":"Error","Body":{"Text":"System.IO.FileLoadException: Could not load file or assembly 'System.Configuration.ConfigurationManager...
```

Going to try with rider plugin-generated projects.
