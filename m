From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-destkop-wayland: Failed to load GLES library: libGLESv2.so.2
Date: Thu, 10 Feb 2022 11:15:54 +0000
Message-ID: <158947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158947
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Starting `element-desktop-wayland` produces the following error message

```
[38:0210/110747.330884:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[38:0210/110747.340808:ERROR:viz_main_impl.cc(161)] Exiting GPU process due to errors during initialization
[50:0210/110747.385964:ERROR:gpu_init.cc(453)] Passthrough is not supported, GL is swiftshader, ANGLE is
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `element-desktop-wayland` package
2. Run `element-desktop` from command line
3. See error message in command output and witness slow performance.

### Expected behavior
`element-desktop-wayland`  should use OpenGL under wayland and work smoothly.

### Additional context
Probably related to https://github.com/siraben/nixpkgs/commit/8faa4ba586c2dec935b23a166305d40044bc2c70

### Notify maintainers
@ma27 @fadenb @mguentner @ekleog @ralith @mjlbach @dandellion @sumnerevans @wmertens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158947
