From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update nginx packages
Date: Fri, 29 Jul 2022 14:15:24 +0000
Message-ID: <183624.c1199361480@nixpkgs.nixlore.dev>
In-Reply-To: <183624@nixpkgs.nixlore.dev>
References: <183624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183624#issuecomment-1199361480
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to break the etag tests. probably need to replace `find_element_by_xpath` with `find_element(By.XPATH, `
