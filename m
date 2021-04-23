From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 23 Apr 2021 00:32:23 +0000
Message-ID: <119398.c825289113@nixpkgs.nixlore.dev>
In-Reply-To: <119398@nixpkgs.nixlore.dev>
References: <119398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119398#issuecomment-825289113
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval is broken on staging-next due to a conflict between 24896293e40cecb2f22cc4db0a13c41697745049 (which makes scandir python 2 only) and dbfbfa380e1 (which adds a python 3 package depending on scandir).  CC @cole-h @FRidh
