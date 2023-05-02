From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu_top: init at 0.1.7
Date: Tue, 02 May 2023 09:39:53 +0000
Message-ID: <229378.c1531175972@nixpkgs.nixlore.dev>
In-Reply-To: <229378@nixpkgs.nixlore.dev>
References: <229378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229378#issuecomment-1531175972
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting this:
```
amdgpu_device_initialize: DRM version is 1.6.0 but this driver is only compatible with 3.x.x.
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: -9', src/main.rs:46:49
stack backtrace:
   0:     0x5565a29f671c - <unknown>
   1:     0x5565a2891c2e - <unknown>
   2:     0x5565a2a04e44 - <unknown>
   3:     0x5565a29f64ff - <unknown>
   4:     0x5565a2a0eedf - <unknown>
   5:     0x5565a2a0fa64 - <unknown>
   6:     0x5565a29f6b74 - <unknown>
   7:     0x5565a29f6adc - <unknown>
   8:     0x5565a2a0f2e1 - <unknown>
   9:     0x5565a28179e2 - <unknown>
  10:     0x5565a2817dd2 - <unknown>
  11:     0x5565a286b026 - <unknown>
  12:     0x5565a286baa8 - <unknown>
  13:     0x5565a28363b3 - <unknown>
  14:     0x5565a287809b - <unknown>
  15:     0x7f2eed38face - __libc_start_call_main
  16:     0x7f2eed38fb89 - __libc_start_main@@GLIBC_2.34
  17:     0x5565a2828d05 - <unknown>
  18:                0x0 - <unknown>
```
Also version v0.1.7-stable has just been released
