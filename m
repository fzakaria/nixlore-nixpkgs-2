From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: Move optional deps to passthru
Date: Fri, 23 Sep 2022 09:34:31 +0000
Message-ID: <192462.c1255993743@nixpkgs.nixlore.dev>
In-Reply-To: <192462@nixpkgs.nixlore.dev>
References: <192462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192462#issuecomment-1255993743
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spyder` failed because of an unrelated reason:
```
       > ERROR: Could not find a version that satisfies the requirement qdarkstyle<3.1.0,>=3.0.2 (from spyder) (from versions: none)
       > ERROR: No matching distribution found for qdarkstyle<3.1.0,>=3.0.2
```
Same goes for `schema-salad`
```
       > ERROR: Could not find a version that satisfies the requirement mistune<0.9,>=0.8.1 (from schema-salad) (from versions: none)
       > ERROR: No matching distribution found for mistune<0.9,>=0.8.1
```
`cwltool` needs `schema-salad` as a dependency.
