From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 172 -> 175
Date: Fri, 14 May 2021 17:54:05 +0000
Message-ID: <123002.r660071803@nixpkgs.nixlore.dev>
In-Reply-To: <123002@nixpkgs.nixlore.dev>
References: <123002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123002#pullrequestreview-660071803
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build and briefly tested with and without `enableBloat = true`.

Closure size change with `enableBloat = false`:
```
/nix/store/9wq374lbxqk0h9wplnpsb4p2x2xqjjfi-diffoscope-172	  358781392
/nix/store/h2cgxsr7nqic5m2f4452x7p2519myq1r-diffoscope-175	  358783744
```

Closure size change with `enableBloat = true`:
```
/nix/store/1pgr113m3kps31h8fcp4jy0fsk43833k-diffoscope-172	 7069437872
/nix/store/ahcpr8vqcwjrk8ydql1zj060qd4gss4s-diffoscope-175	 7118442704
```

Reviewed-by: danielfullmer <danielfullmer@users.noreply.github.com>
