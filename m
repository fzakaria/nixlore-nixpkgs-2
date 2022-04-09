From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doit: 0.34.2 -> 0.35.0
Date: Sat, 09 Apr 2022 20:46:44 +0000
Message-ID: <167899.c1094121898@nixpkgs.nixlore.dev>
In-Reply-To: <167899@nixpkgs.nixlore.dev>
References: <167899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167899#issuecomment-1094121898
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with this example:

```python
def task_hello():
    """hello"""

    def python_hello(targets):
        with open(targets[0], "a") as output:
            output.write("Python says Hello World!!!\n")

    return {
        'actions': [python_hello],
        'targets': ["hello.txt"],
        }
```

Seems to work fine.
