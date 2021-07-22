From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and qtwebengine based browsers have broken text rendering (invisible)
Date: Thu, 22 Jul 2021 13:03:22 +0000
Message-ID: <131074.c884894418@nixpkgs.nixlore.dev>
In-Reply-To: <131074@nixpkgs.nixlore.dev>
References: <131074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131074#issuecomment-884894418
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm it (noticed it a few hours ago) but didn't have time to investigate so far. A good revision is b59c06dc92f8d03660eb4155754d93a6c34cda83 and a bad revision adbf99843c96a7d996e724edf73e59c1f9192ee0 so something between those two revisions must've caused this regression (it's unrelated to Chromium updates). I suspect either acdcb8566ae560752a8a1ce3aacc617a3da6cdd5 or maybe 824c83d7cee7afdc095ef01a5cc0fc447bb31506.
