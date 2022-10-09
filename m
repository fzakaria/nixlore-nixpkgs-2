From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 404.0.0 -> 405.0.0
Date: Sun, 09 Oct 2022 14:37:27 +0000
Message-ID: <195229.c1272555915@nixpkgs.nixlore.dev>
In-Reply-To: <195229@nixpkgs.nixlore.dev>
References: <195229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195229#issuecomment-1272555915
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iAmMrinal0 It might not. `cloud_sql_proxy` is started by this command in order to connect to an instance. If you don't provide the instance name it won't even attempt to start it.
