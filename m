From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: Apply Darwin specific patch only on Darwin
Date: Mon, 13 Mar 2023 11:28:52 +0000
Message-ID: <220962.c1465973100@nixpkgs.nixlore.dev>
In-Reply-To: <220962@nixpkgs.nixlore.dev>
References: <220962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220962#issuecomment-1465973100
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see @wegank. Unless other precautions are taken (see https://github.com/NixOS/nixpkgs/pull/220891#pullrequestreview-1336235713) applying the patch can break libbsd on other platforms. Open to bounce around other ideas how to approach this best.
