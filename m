From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-swagger: 0.26.1 -> 0.27.0
Date: Tue, 06 Apr 2021 08:38:37 +0000
Message-ID: <118215.r628714893@nixpkgs.nixlore.dev>
In-Reply-To: <118215@nixpkgs.nixlore.dev>
References: <118215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118215#pullrequestreview-628714893
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118215#issuecomment-813940845)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118215]$ ./results/go-swagger/bin/swagger validate https://raw.githubusercontent.com/swagger-api/swagger-spec/master/examples/v2.0/json/petstore-expanded.json
2021/04/06 10:37:46 
The swagger spec at "https://raw.githubusercontent.com/swagger-api/swagger-spec/master/examples/v2.0/json/petstore-expanded.json" is valid against swagger specification 2.0
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
