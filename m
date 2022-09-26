From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Mon, 26 Sep 2022 19:35:33 +0000
Message-ID: <188306.c1258524362@nixpkgs.nixlore.dev>
In-Reply-To: <188306@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#issuecomment-1258524362
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this merged just in time for CVE-2022-40604 & CVE-2022-40754 :)

https://nvd.nist.gov/vuln/detail/CVE-2022-40604
https://nvd.nist.gov/vuln/detail/CVE-2022-40754

Fancy preparing a bump to 2.4.0? The update script doesn't seem to work for me:

```
update-source-version: error: Failed to convert hash to SRI representation!
```

Edit: if that proves tricky for some reason the patches look fairly trivial.
