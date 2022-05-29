From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.6.0 -> 1.7.1
Date: Sun, 29 May 2022 11:25:03 +0000
Message-ID: <170781.c1140428351@nixpkgs.nixlore.dev>
In-Reply-To: <170781@nixpkgs.nixlore.dev>
References: <170781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170781#issuecomment-1140428351
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When rebasing this PR to `master` we get the following additional failures:
```
paperless-ngx>          - documents/tests/test_tasks.py:399 TestTasks.test_barcode_splitter
paperless-ngx>          - documents/tests/test_tasks.py:230 TestTasks.test_scan_file_for_separating_barcodes
paperless-ngx>          - documents/tests/test_tasks.py:418 TestTasks.test_consume_barcode_file
paperless-ngx>          - documents/tests/test_tasks.py:240 TestTasks.test_scan_file_for_separating_barcodes2
paperless-ngx>          - documents/tests/test_tasks.py:431 TestTasks.test_consume_barcode_tiff_file
paperless-ngx>          - documents/tests/test_tasks.py:245 TestTasks.test_scan_file_for_separating_barcodes3
paperless-ngx>          - documents/tests/test_tasks.py:255 TestTasks.test_scan_file_for_separating_barcodes4
paperless-ngx>          - documents/tests/test_tasks.py:265 TestTasks.test_scan_file_for_separating_barcodes_upsidedown
paperless-ngx>          - documents/tests/test_tasks.py:307 TestTasks.test_scan_file_for_separating_custom_128_barcodes
paperless-ngx>          - documents/tests/test_tasks.py:285 TestTasks.test_scan_file_for_separating_custom_barcodes
paperless-ngx>          - documents/tests/test_tasks.py:296 TestTasks.test_scan_file_for_separating_custom_qr_barcodes
paperless-ngx>          - documents/tests/test_tasks.py:275 TestTasks.test_scan_file_for_separating_qr_barcodes
paperless-ngx>          - documents/tests/test_tasks.py:318 TestTasks.test_scan_file_for_separating_wrong_qr_barcodes
```
We should fix the single remaining failure first (contributions welcome!) and then rebase, while fixing the dependency that's causing the other errors.
