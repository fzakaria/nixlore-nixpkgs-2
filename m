From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vouch-proxy: 0.36.0 -> 0.37.0
Date: Tue, 26 Apr 2022 09:07:22 +0000
Message-ID: <170371.c1109544977@nixpkgs.nixlore.dev>
In-Reply-To: <170371@nixpkgs.nixlore.dev>
References: <170371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170371#issuecomment-1109544977
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the tests fail:
```
--- FAIL: Test_normalizeLoginURL (0.00s)
    --- PASS: Test_normalizeLoginURL/extra_params (0.00s)
    --- PASS: Test_normalizeLoginURL/extra_params_(blank) (0.00s)
    --- PASS: Test_normalizeLoginURL/prior_params (0.00s)
    --- PASS: Test_normalizeLoginURL/vouch-*_params_after (0.00s)
    --- PASS: Test_normalizeLoginURL/vouch-*_params_before (0.00s)
    --- PASS: Test_normalizeLoginURL/x-vouch-*_params_after (0.00s)
    --- PASS: Test_normalizeLoginURL/x-vouch-*_params_before (0.00s)
    --- PASS: Test_normalizeLoginURL/params_after_vouch-*_params (0.00s)
    --- PASS: Test_normalizeLoginURL/params_after_x-vouch-*_params (0.00s)
    --- PASS: Test_normalizeLoginURL/all_params (0.00s)
    --- PASS: Test_normalizeLoginURL/all_params_(encoded) (0.00s)
    --- FAIL: Test_normalizeLoginURL/all_params_(semicolons) (0.00s)
    --- FAIL: Test_normalizeLoginURL/all_params_(encoded,_semicolons) (0.00s)
    --- PASS: Test_normalizeLoginURL/Vouch_Proxy_README_(with_error) (0.00s)
    --- PASS: Test_normalizeLoginURL/Vouch_Proxy_README_(blank_error) (0.00s)
    --- FAIL: Test_normalizeLoginURL/Vouch_Proxy_README_(semicolons,_blank_error) (0.00s)
    --- PASS: Test_normalizeLoginURL/rd_param_appended_by_Nginx_Ingress (0.00s)
```
