From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Fri, 07 Jul 2023 09:44:24 +0000
Message-ID: <241458.c1625148211@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#issuecomment-1625148211
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poetry `1.4.2` currently also fails to build on the unstable channel due to the linked issue #241227 with the following message:
```text
> ERROR: Could not find a version that satisfies the requirement cachecontrol[filecache]<0.13.0,>=0.12.9 (from poetry) (from versions: none)
> ERROR: No matching distribution found for cachecontrol[filecache]<0.13.0,>=0.12.9
```
