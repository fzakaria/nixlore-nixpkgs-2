From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Sun, 20 Aug 2023 15:14:12 +0000
Message-ID: <249553.c1685309135@nixpkgs.nixlore.dev>
In-Reply-To: <249553@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#issuecomment-1685309135
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the following error.


```
error: cannot download gpt4all-1.0.8-py3-none-manylinux1_x86_64.whl from any mirror
error: builder for '/nix/store/76zhylpq9519samv27imd0xrakbqgccc-gpt4all-1.0.8-py3-none-manylinux1_x86_64.whl.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://files.pythonhosted.org/packages/py2.py3/g/gpt4all/gpt4all-1.0.8-py3-none-manylinux1_x86_64.whl
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download gpt4all-1.0.8-py3-none-manylinux1_x86_64.whl from any mirror
```
