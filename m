From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVimPlugin: don't set rtp attribute
Date: Thu, 29 Sep 2022 15:35:38 +0000
Message-ID: <193529.c1262456456@nixpkgs.nixlore.dev>
In-Reply-To: <193529@nixpkgs.nixlore.dev>
References: <193529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193529#issuecomment-1262456456
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... maybe we could give a warning if someone tries to access it ?

Did you mean that we should continue with #192733 but set `rtp` to something using `lib.warn` or `throw`?
