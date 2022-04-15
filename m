From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixed `dm-haiku` and `flax` builds
Date: Fri, 15 Apr 2022 20:02:04 +0000
Message-ID: <168545.c1100351157@nixpkgs.nixlore.dev>
In-Reply-To: <168545@nixpkgs.nixlore.dev>
References: <168545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168545#issuecomment-1100351157
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh python310.dm-haiku is failing but python39Packages.dm-haiku seems to work... not sure why that would be. Here's the error:
```
error: builder for '/nix/store/q7d62w8ifxdglklw5l992rc4nsx3vn5f-python3.10-dm-haiku-0.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED haiku/_src/conv_test.py::ConvTest::test_connect_conv_padding_function_same0
       > FAILED haiku/_src/rms_norm_test.py::RMSNormTest::test_simple_case_with_scale
       > FAILED haiku/_src/conv_test.py::ConvTest::test_connect_conv_padding_function_valid2
       > FAILED haiku/_src/rms_norm_test.py::RMSNormTest::test_slice_axis - AttributeE...
       > FAILED haiku/_src/rms_norm_test.py::RMSNormTest::test_zero_inputs - Attribute...
       > FAILED haiku/_src/rms_norm_test.py::RMSNormTest::test_invalid_axis_ListString
       > FAILED haiku/_src/rms_norm_test.py::RMSNormTest::test_invalid_axis_String - A...
       > FAILED haiku/_src/rms_norm_test.py::RMSNormTest::test_simple_case - Attribute...
       > FAILED haiku/_src/integration/float64_test.py::Float64Test::test_float64_ConvND
       > ==== 13 failed, 2168 passed, 53 skipped, 723 warnings in 154.62s (0:02:34) =====
```
Full log: https://gist.github.com/samuela/98a8e60cf06f76fd514014cfa2fc12b8
