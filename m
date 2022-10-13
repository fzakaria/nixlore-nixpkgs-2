From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Thu, 13 Oct 2022 14:53:59 +0000
Message-ID: <195416.c1277744931@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1277744931
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@McSinyx I got your Patch to work with geoclue. The mepo binary doesn't directly call geoclue, it uses the provided `where-am-i` binary for this. Thus, you need to set the corresponding `appConfig` settings for where-am-i, not mepo. `isSystem` can be false.
