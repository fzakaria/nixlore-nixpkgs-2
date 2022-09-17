From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Sat, 17 Sep 2022 16:00:41 +0000
Message-ID: <188306.r1111449042@nixpkgs.nixlore.dev>
In-Reply-To: <188306@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#pullrequestreview-1111449042
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Agreed, much of the value proposition of airflow is that it can import and use your own python libraries in the DAG construction and execution.  To do that airflow needs to be a library in your python stack.

Since this fixes the build and security issues, it seems fine to merge.  Thanks for following the established patterns in home-assistant, too!

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
