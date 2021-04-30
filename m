From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: 0.1.2.1 -> 0.1.3
Date: Fri, 30 Apr 2021 14:24:22 +0000
Message-ID: <119615.r649269496@nixpkgs.nixlore.dev>
In-Reply-To: <119615@nixpkgs.nixlore.dev>
References: <119615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119615#pullrequestreview-649269496
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yay, should be finally good to go then :)

> Does this also fix the cagebreak test?

Didn't test it but yes, it should (at least if it's the same / a similar segfault). Feel free to reuse the fix.

Seems like wlroots 0.13 had some change that breaks with `-vga std` (the default). But that fully virtualized driver is so slow that likely almost no one uses that configuration anyway (and it might also depend on the Mesa version, kernel drivers, etc.).

Reviewed-by: primeos <primeos@users.noreply.github.com>
