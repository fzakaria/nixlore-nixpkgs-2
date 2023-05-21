From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-container-registry: init at 3.74.0
Date: Sun, 21 May 2023 17:47:51 +0000
Message-ID: <233266.c1556239050@nixpkgs.nixlore.dev>
In-Reply-To: <233266@nixpkgs.nixlore.dev>
References: <233266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233266#issuecomment-1556239050
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed we don't actually need to keep the registry version in our data.json because there is no specific version listed in the gitlab-org/gitlab repository. I'm going to remove that part from our update script
