From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_video-trimmer_0.8.0_=E2=86=92_0.8.1?=
Date: Fri, 12 May 2023 15:32:50 +0000
Message-ID: <231489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231489
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: video-trimmer
- Latest released version: 0.8.1
- Current version on the unstable channel: 0.8.0
- Current version on the stable/release channel: 0.8.0
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

currently video-trimmer doesn't work at all (on unstable at least):
```
$  , video-trimmer
thread 'main' panicked at 'Failed to retrieve template child. Please check that it has been bound and has a #[template_child] attribute.', /build/video-trimmer-0.8.0-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
aiui this has been fixed upstream in 0.8.1.

**Notify maintainers**
@doronbehar

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231489
