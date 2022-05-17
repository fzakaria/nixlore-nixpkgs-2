From: "reversebeginner" <reversebeginner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install redpanda
Date: Tue, 17 May 2022 07:09:59 +0000
Message-ID: <172784.c1128496777@nixpkgs.nixlore.dev>
In-Reply-To: <172784@nixpkgs.nixlore.dev>
References: <172784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172784#issuecomment-1128496777
X-GitHub-Login: reversebeginner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your PR in the [upstream](https://github.com/redpanda-data/redpanda/issues/4773). I actually can unzip it, but still can't run the binary with the same error messages.

```bash
$ wget https://github.com/redpanda-data/redpanda/releases/download/v22.1.3/rpk-linux-amd64.zip
$ unzip rpk-linux-amd64.zip
Archive:  rpk-linux-amd64.zip
  inflating: rpk

$ ./rpk --help
bash: ./rpk: No such file or directory
```
