From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresml: init at 2.5.1
Date: Mon, 24 Apr 2023 11:42:36 +0000
Message-ID: <227858.c1519989397@nixpkgs.nixlore.dev>
In-Reply-To: <227858@nixpkgs.nixlore.dev>
References: <227858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227858#issuecomment-1519989397
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a lightgbm-sys missing symbol even after packaging that c++ dependency. It must be that vendoring the dependency doesn't work properly. I'll retry periodically, but this doesn't look good.
