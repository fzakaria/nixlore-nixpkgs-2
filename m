From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode missing libGLESv2.so, gpu accel disabled
Date: Thu, 10 Aug 2023 08:50:56 +0000
Message-ID: <248200.c1672820758@nixpkgs.nixlore.dev>
In-Reply-To: <248200@nixpkgs.nixlore.dev>
References: <248200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248200#issuecomment-1672820758
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost works. There is a different error now. `code --status` says `enabled_readback` for gpu accel instead of `disabled`. But terminal rendering is still laggy.

```
[28792:0810/105035.591542:ERROR:gl_display.cc(508)] EGL Driver message (Error) eglCreateContext: EGL_BAD_MATCH error: In eglCreateContext: Failure in argument parsing
[28792:0810/105035.591691:ERROR:gl_display.cc(508)] EGL Driver message (Error) eglCreateContext: EGL_BAD_MATCH error: In eglCreateContext: Failure in argument parsing
[28792:0810/105035.591806:ERROR:gl_context_egl.cc(370)] eglCreateContext failed with error EGL_BAD_MATCH
[28792:0810/105035.591920:ERROR:gles2_command_buffer_stub.cc(336)] ContextResult::kFatalFailure: Failed to create context.
```
