From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmtoo: init at unstable-2021-11-09
Date: Tue, 12 Apr 2022 15:15:04 +0000
Message-ID: <163473.c1096860954@nixpkgs.nixlore.dev>
In-Reply-To: <163473@nixpkgs.nixlore.dev>
References: <163473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163473#issuecomment-1096860954
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
url = 'tests/RMTTest-Blackbox/RMTTest-TemplateProject/input/Config.yaml'
    def create_cfg_from_file(self, url):
        """Creates dict from YAML file"""
        if url.startswith("file://"):
            url = url[7:]
>       with open(url, "r") as yfd:
E       FileNotFoundError: [Errno 2] No such file or directory: 'tests/RMTTest-Blackbox/RMTTest-TemplateProject/input/Config.yaml'
rmtoo/lib/configuration/Cfg.py:130: FileNotFoundError
```
