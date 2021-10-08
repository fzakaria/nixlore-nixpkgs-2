From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.32.1 -> 0.33.1
Date: Fri, 08 Oct 2021 08:59:47 +0000
Message-ID: <140769.c938472337@nixpkgs.nixlore.dev>
In-Reply-To: <140769@nixpkgs.nixlore.dev>
References: <140769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140769#issuecomment-938472337
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to `enableOpaWasm` and added a trace warning as it'll be more visible than a comment. Also people working around open-policy-agent are getting interested in reproducibility

Also spotted completions weren't bundled so fixed that:

![image](https://user-images.githubusercontent.com/9866621/136528457-231b142a-a615-4bf8-ac22-c6aae789f84b.png)
