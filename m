From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescale-prometheus: init at 0.1.0-beta.1
Date: Thu, 13 Aug 2020 18:25:08 +0000
Message-ID: <95359.c673638054@nixpkgs.nixlore.dev>
In-Reply-To: <95359@nixpkgs.nixlore.dev>
References: <95359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95359#issuecomment-673638054
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like it if we can give the commit Hash into go build, without it this output is printed (commit hash missing)
> 
> ```
> {"caller":"main.go:158","level":"info","msg":"Version:0.1.0-beta.1; Commit Hash: ","ts":"2020-08-13T17:48:29.773Z"}
> ```

We are not able to implement it, and its not an error. So should be fine without it.
