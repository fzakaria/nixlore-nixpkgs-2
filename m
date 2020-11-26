From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.3.0
Date: Thu, 26 Nov 2020 13:23:36 +0000
Message-ID: <102466.c734296293@nixpkgs.nixlore.dev>
In-Reply-To: <102466@nixpkgs.nixlore.dev>
References: <102466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102466#issuecomment-734296293
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also not building on linux though:
```
error: --- Error --- build-remote
build of '/nix/store/qzfb3px7rcav95f1mg7rh8n5r29hpmha-httpie-2.3.0.drv' on 'ssh-ng://builder-ng' failed: error: --- Error --- nix-daemon
builder for '/nix/store/qzfb3px7rcav95f1mg7rh8n5r29hpmha-httpie-2.3.0.drv' failed with exit code 1; last 10 log lines:
  http: error: NewConnectionError: <urllib3.connection.HTTPConnection object at 0x7ffff286b8e0>: Failed to establish a new connection: [Errno -2] Name or service not known

  =========================== short test summary info ============================
  FAILED tests/test_uploads.py::test_chunked_json - urllib3.exceptions.NewConne...
  FAILED tests/test_uploads.py::test_chunked_form - urllib3.exceptions.NewConne...
  FAILED tests/test_uploads.py::test_chunked_stdin - urllib3.exceptions.NewConn...
  FAILED tests/test_uploads.py::TestMultipartFormDataFileUpload::test_multipart_chunked
  FAILED tests/test_uploads.py::TestRequestBodyFromFilePath::test_request_body_from_file_by_path_chunked
  ================== 5 failed, 337 passed, 4 skipped in 13.03s ===================

error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/qzfb3px7rcav95f1mg7rh8n5r29hpmha-httpie-2.3.0.drv' failed with exit code 1
```
