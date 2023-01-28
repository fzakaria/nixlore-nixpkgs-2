From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanjuuni: init at 0.2
Date: Sat, 28 Jan 2023 20:27:44 +0000
Message-ID: <208462.c1407479472@nixpkgs.nixlore.dev>
In-Reply-To: <208462@nixpkgs.nixlore.dev>
References: <208462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208462#issuecomment-1407479472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are asking for backport almost **two months** later - and after the end of year. 

```
bash$ git diff 131aff3f5e8ac211eac5094c0c78963121dd8cdd..upstream/release-22.11
   482081 1854757 23702872
bash$
```

Almost 500k-line diff.

Also, as I have seen, nothing about 

> investigate the brokenness

was vaguely tried.

I am very liberal about backporting changes, however you should have suggested this two months ago, the same day this was merged at least.
