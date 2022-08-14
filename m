From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 19:06:11 +0000
Message-ID: <186643.c1214432400@nixpkgs.nixlore.dev>
In-Reply-To: <186643@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#issuecomment-1214432400
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would also be best to squash the commits something like this, where the top is the latest commit, and bottom the earliest: 
```markdown
* onnxruntime: 1.10.0 -> 1.12.1
* onnxruntime: init at 1.10.0
* oneDDN: 2.3.2 -> 2.6.1
```
In general we always prefer to have a single commit for new package inclusions, but seeing how this is based off of an existing PR, I think retainining authorship of the commit taken from it makes sense. Any future suggestions from reviews can be squashed into the `onnxruntime: 1.10.0 -> 1.12.1` commit.
