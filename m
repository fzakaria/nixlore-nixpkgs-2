From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neothesia: init at unstable-2024-07-21
Date: Tue, 14 Nov 2023 13:41:09 +0000
Message-ID: <256882.c1810225869@nixpkgs.nixlore.dev>
In-Reply-To: <256882@nixpkgs.nixlore.dev>
References: <256882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256882#issuecomment-1810225869
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, on my latest build, Neothesia crashes.
```console
thread 'main' panicked at 'called `Option::unwrap()` on a `None` value', /build/cargo-vendor-dir/wgpu-hal-0.17.1/src/gles/egl.rs:813:77
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: queue 0x55df0e934650 destroyed while proxies still attached:
  xdg_wm_base@21 still attached
  wl_output@15 still attached
  wl_output@14 still attached
  wl_seat@13 still attached
  xdg_activation_v1@12 still attached
  wp_viewporter@11 still attached
  zwp_text_input_manager_v3@10 still attached
  zwp_pointer_constraints_v1@9 still attached
  zwp_relative_pointer_manager_v1@8 still attached
  zxdg_decoration_manager_v1@7 still attached
  wl_subcompositor@6 still attached
  wl_compositor@5 still attached
  wl_shm@4 still attached
  wl_registry@2 still attached
```
