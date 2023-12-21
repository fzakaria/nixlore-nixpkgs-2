From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python flask module crashing when passed the --debug flag
Date: Thu, 21 Dec 2023 15:55:36 +0000
Message-ID: <245450.c1866549322@nixpkgs.nixlore.dev>
In-Reply-To: <245450@nixpkgs.nixlore.dev>
References: <245450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245450#issuecomment-1866549322
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit fixing this issue is: https://github.com/pallets/werkzeug/commit/51b8402ec419b7afdc098cbd37953c8e125df10c, we can patch this on 23.05 but it would be a mass rebuild I guess?
