From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.6.18 -> 0.7.0
Date: Mon, 28 Dec 2020 04:53:11 +0000
Message-ID: <107751.c751573997@nixpkgs.nixlore.dev>
In-Reply-To: <107751@nixpkgs.nixlore.dev>
References: <107751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107751#issuecomment-751573997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107751` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.kdenlive
- libsForQt514.kdenlive
- python37Packages.baselines
- python37Packages.rl-coach

  30 packages failed to build:

- MIDIVisualizer
- ffmpeg-full
- handbrake
- hydron
- libsForQt5.kdenlive (kdeApplications.kdenlive ,libsForQt515.kdenlive)
- liquidsoap
- manim
- olive-editor
- printrun
- python37Packages.gym
- python37Packages.moderngl-window
- python37Packages.pydub
- python37Packages.pyglet
- python37Packages.pytmx
- python37Packages.roboschool
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pytmx
- python38Packages.roboschool
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- python39Packages.roboschool
- rav1e
- soundkonverter
- webcamoid

  1 package built:

- cargo-c

rave1e
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8lgb5hbfaqbl3wfw5r2jfj6gzdc33crw-rav1e-0.4.0-alpha-source
source root is rav1e-0.4.0-alpha-source
unpacking source archive /nix/store/vv1ln8w7j2hhilr64nbi7iwbn077272k-rav1e-0.4.0-alpha-vendor.tar.gz
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Validating consistency between /build/rav1e-0.4.0-alpha-source/Cargo.lock and /build/rav1e-0.4.0-alpha-vendor.tar.gz/Cargo.lock
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
++ env CC_x86_64-unknown-linux-gnu=/nix/store/b96dqbx6pri2xp2xxlq6i269virrdaw6-gcc-wrapper-9.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/b96dqbx6pri2xp2xxlq6i269virrdaw6-gcc-wrapper-9.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/b96dqbx6pri2xp2xxlq6i269virrdaw6-gcc-wrapper-9.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/b96dqbx6pri2xp2xxlq6i269virrdaw6-gcc-wrapper-9.3.0/bin/c++ cargo build -j 2 --release --target x86_64-unknown-linux-gnu --frozen
[0m[0m[1m[32m   Compiling[0m autocfg v1.0.1
[0m[0m[1m[32m   Compiling[0m libc v0.2.77
[0m[0m[1m[32m   Compiling[0m maybe-uninit v2.0.0
[0m[0m[1m[32m   Compiling[0m rayon-core v1.8.0
[0m[0m[1m[32m   Compiling[0m lazy_static v1.4.0
[0m[0m[1m[32m   Compiling[0m memchr v2.3.3
[0m[0m[1m[32m   Compiling[0m proc-macro2 v1.0.21
[0m[0m[1m[32m   Compiling[0m cfg-if v0.1.10
[0m[0m[1m[32m   Compiling[0m unicode-xid v0.2.1
[0m[0m[1m[32m   Compiling[0m bitflags v1.2.1
[0m[0m[1m[32m   Compiling[0m syn v1.0.41
[0m[0m[1m[32m   Compiling[0m scopeguard v1.1.0
[0m[0m[1m[32m   Compiling[0m either v1.6.0
[0m[0m[1m[32m   Compiling[0m semver-parser v0.7.0
[0m[0m[1m[32m   Compiling[0m log v0.4.11
[0m[0m[1m[32m   Compiling[0m regex-syntax v0.6.18
[0m[0m[1m[32m   Compiling[0m unicode-width v0.1.8
[0m[0m[1m[32m   Compiling[0m arrayvec v0.5.1
[0m[0m[1m[32m   Compiling[0m noop_proc_macro v0.3.0
[0m[0m[1m[32m   Compiling[0m arc-swap v0.4.7
[0m[0m[1m[32m   Compiling[0m lab v0.7.2
[0m[0m[1m[32m   Compiling[0m bitstream-io v0.9.0
[0m[0m[1m[32m   Compiling[0m scan_fmt v0.2.5
[0m[0m[1m[32m   Compiling[0m paste v1.0.1
[0m[0m[1m[32m   Compiling[0m y4m v0.7.0
[0m[0m[1m[32m   Compiling[0m crossbeam-utils v0.7.2
[0m[0m[1m[32m   Compiling[0m memoffset v0.5.5
[0m[0m[1m[32m   Compiling[0m crossbeam-epoch v0.8.2
[0m[0m[1m[32m   Compiling[0m num-traits v0.2.12
[0m[0m[1m[32m   Compiling[0m num-integer v0.1.43
[0m[0m[1m[32m   Compiling[0m rayon v1.4.0
[0m[0m[1m[32m   Compiling[0m thread_local v1.0.1
[0m[0m[1m[32m   Compiling[0m semver v0.9.0
[0m[0m[1m[32m   Compiling[0m itertools v0.9.0
[0m[0m[1m[32m   Compiling[0m textwrap v0.11.0
[0m[0m[1m[32m   Compiling[0m ivf v0.1.0 (/build/rav1e-0.4.0-alpha-source/ivf)
[0m[0m[1m[32m   Compiling[0m rustc_version v0.2.3
[0m[0m[1m[32m   Compiling[0m time v0.1.44
[0m[0m[1m[32m   Compiling[0m num_cpus v1.13.0
[0m[0m[1m[32m   Compiling[0m jobserver v0.1.21
[0m[0m[1m[32m   Compiling[0m terminal_size v0.1.13
[0m[0m[1m[32m   Compiling[0m signal-hook-registry v1.2.1
[0m[0m[1m[32m   Compiling[0m termios v0.3.2
[0m[0m[1m[32m   Compiling[0m aho-corasick v0.7.13
[0m[0m[1m[32m   Compiling[0m clap v2.33.3
[0m[0m[1m[32m   Compiling[0m quote v1.0.7
[0m[0m[1m[32m   Compiling[0m fern v0.6.0
[0m[0m[1m[32m   Compiling[0m cc v1.0.59
[0m[0m[1m[32m   Compiling[0m signal-hook v0.1.16
[0m[0m[1m[32m   Compiling[0m crossbeam-channel v0.4.4
[0m[0m[1m[32m   Compiling[0m regex v1.3.9
[0m[0m[1m[32m   Compiling[0m simd_helpers v0.1.0
[0m[0m[1m[32m   Compiling[0m crossbeam-deque v0.7.3
[0m[0m[1m[32m   Compiling[0m chrono v0.4.15
[0m[0m[1m[32m   Compiling[0m console v0.12.0
[0m[0m[1m[32m   Compiling[0m vergen v3.0.4 (/build/rav1e-0.4.0-alpha-source/crates/vergen)
[0m[0m[1m[32m   Compiling[0m num-derive v0.3.2
[0m[0m[1m[32m   Compiling[0m thiserror-impl v1.0.20
[0m[0m[1m[32m   Compiling[0m arg_enum_proc_macro v0.3.0
[0m[0m[1m[32m   Compiling[0m v_frame v0.1.0 (/build/rav1e-0.4.0-alpha-source/v_frame)
[0m[0m[1m[32m   Compiling[0m thiserror v1.0.20
[0m[0m[1m[32m   Compiling[0m nasm-rs v0.2.0
[0m[0m[1m[32m   Compiling[0m av-metrics v0.5.1
[0m[0m[1m[32m   Compiling[0m rav1e v0.4.0-alpha (/build/rav1e-0.4.0-alpha-source)
[0m[0m[1m[32m    Finished[0m release [optimized + debuginfo] target(s) in 4m 43s
[0m[0m[1m[32m   Compiling[0m cfg-if v0.1.10
[0m[0m[1m[32m   Compiling[0m lazy_static v1.4.0
[0m[0m[1m[32m   Compiling[0m scopeguard v1.1.0
[0m[0m[1m[32m   Compiling[0m either v1.6.0
[0m[0m[1m[32m   Compiling[0m unicode-width v0.1.8
[0m[0m[1m[32m   Compiling[0m regex-syntax v0.6.18
[0m[0m[1m[32m   Compiling[0m arc-swap v0.4.7
[0m[0m[1m[32m   Compiling[0m bitstream-io v0.9.0
[0m[0m[1m[32m   Compiling[0m lab v0.7.2
[0m[0m[1m[32m   Compiling[0m scan_fmt v0.2.5
[0m[0m[1m[32m   Compiling[0m arrayvec v0.5.1
[0m[0m[1m[32m   Compiling[0m y4m v0.7.0
[0m[0m[1m[32m   Compiling[0m libc v0.2.77
[0m[0m[1m[32m   Compiling[0m maybe-uninit v2.0.0
[0m[0m[1m[32m   Compiling[0m memchr v2.3.3
[0m[0m[1m[32m   Compiling[0m rayon-core v1.8.0
[0m[0m[1m[32m   Compiling[0m bitflags v1.2.1
[0m[0m[1m[32m   Compiling[0m log v0.4.11
[0m[0m[1m[32m   Compiling[0m textwrap v0.11.0
[0m[0m[1m[32m   Compiling[0m thread_local v1.0.1
[0m[0m[1m[32m   Compiling[0m itertools v0.9.0
[0m[0m[1m[32m   Compiling[0m crossbeam-utils v0.7.2
[0m[0m[1m[32m   Compiling[0m memoffset v0.5.5
[0m[0m[1m[32m   Compiling[0m crossbeam-epoch v0.8.2
[0m[0m[1m[32m   Compiling[0m num-traits v0.2.12
[0m[0m[1m[32m   Compiling[0m rayon v1.4.0
[0m[0m[1m[32m   Compiling[0m ivf v0.1.0 (/build/rav1e-0.4.0-alpha-source/ivf)
[0m[0m[1m[32m   Compiling[0m aho-corasick v0.7.13
[0m[0m[1m[32m   Compiling[0m clap v2.33.3
[0m[0m[1m[32m   Compiling[0m fern v0.6.0
[0m[0m[1m[32m   Compiling[0m num_cpus v1.13.0
[0m[0m[1m[32m   Compiling[0m termios v0.3.2
[0m[0m[1m[32m   Compiling[0m signal-hook-registry v1.2.1
[0m[0m[1m[32m   Compiling[0m terminal_size v0.1.13
[0m[0m[1m[32m   Compiling[0m crossbeam-channel v0.4.4
[0m[0m[1m[32m   Compiling[0m regex v1.3.9
[0m[0m[1m[32m   Compiling[0m signal-hook v0.1.16
[0m[0m[1m[32m   Compiling[0m crossbeam-deque v0.7.3
[0m[0m[1m[32m   Compiling[0m v_frame v0.1.0 (/build/rav1e-0.4.0-alpha-source/v_frame)
[0m[0m[1m[32m   Compiling[0m thiserror v1.0.20
[0m[0m[1m[32m   Compiling[0m av-metrics v0.5.1
[0m[0m[1m[32m   Compiling[0m console v0.12.0
[0m[0m[1m[32m   Compiling[0m rav1e v0.4.0-alpha (/build/rav1e-0.4.0-alpha-source)
[0m[0m[1m[32m    Finished[0m release [optimized + debuginfo] target(s) in 2m 15s
[0m[0m[1m[32m    Building[0m pkg-config file
[0m[0m[1m[32m    Building[0m pkg-config file
[0m[0m[1m[32m    Building[0m header file using cbindgen
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Running cargo test --release --target x86_64-unknown-linux-gnu --frozen --  
[0m[0m[1m[32m   Compiling[0m serde v1.0.116
[0m[0m[1m[32m   Compiling[0m byteorder v1.3.4
[0m[0m[1m[32m   Compiling[0m ryu v1.0.5
[0m[0m[1m[32m   Compiling[0m getrandom v0.1.15
[0m[0m[1m[32m   Compiling[0m itoa v0.4.6
[0m[0m[1m[32m   Compiling[0m serde_json v1.0.57
[0m[0m[1m[32m   Compiling[0m predicates-core v1.0.0
[0m[0m[1m[32m   Compiling[0m difference v2.0.0
[0m[0m[1m[32m   Compiling[0m doc-comment v0.3.3
[0m[0m[1m[32m   Compiling[0m serde_derive v1.0.116
[0m[0m[1m[32m   Compiling[0m treeline v0.1.0
[0m[0m[1m[32m   Compiling[0m half v1.6.0
[0m[0m[1m[32m   Compiling[0m ppv-lite86 v0.2.9
[0m[0m[1m[32m   Compiling[0m same-file v1.0.6
[0m[0m[1m[32m   Compiling[0m oorandom v11.1.2
[0m[0m[1m[32m   Compiling[0m ansi_term v0.11.0
[0m[0m[1m[32m   Compiling[0m semver-parser v0.7.0
[0m[0m[1m[32m   Compiling[0m predicates v1.0.5
[0m[0m[1m[32m   Compiling[0m predicates-tree v1.0.0
[0m[0m[1m[32m   Compiling[0m walkdir v2.3.1
[0m[0m[1m[32m   Compiling[0m pretty_assertions v0.6.1
[0m[0m[1m[32m   Compiling[0m semver v0.10.0
[0m[0m[1m[32m   Compiling[0m atty v0.2.14
[0m[0m[1m[32m   Compiling[0m wait-timeout v0.2.0
[0m[0m[1m[32m   Compiling[0m csv-core v0.1.10
[0m[0m[1m[32m   Compiling[0m cast v0.2.3
[0m[0m[1m[32m   Compiling[0m regex-automata v0.1.9
[0m[0m[1m[32m   Compiling[0m plotters v0.2.15
[0m[0m[1m[32m   Compiling[0m rand_core v0.5.1
[0m[0m[1m[32m   Compiling[0m assert_cmd v1.0.1
[0m[0m[1m[32m   Compiling[0m serde_cbor v0.11.1
[0m[0m[1m[32m   Compiling[0m bstr v0.2.13
[0m[0m[1m[32m   Compiling[0m rand_chacha v0.2.2
[0m[0m[1m[32m   Compiling[0m interpolate_name v0.2.3
[0m[0m[1m[32m   Compiling[0m tinytemplate v1.1.0
[0m[0m[1m[32m   Compiling[0m csv v1.1.3
[0m[0m[1m[32m   Compiling[0m rand v0.7.3
[0m[0m[1m[32m   Compiling[0m criterion-plot v0.4.3
[0m[0m[1m[32m   Compiling[0m criterion v0.3.3
[0m[0m[1m[32m   Compiling[0m rav1e v0.4.0-alpha (/build/rav1e-0.4.0-alpha-source)
[0m[0m[1m[32m    Finished[0m release [optimized + debuginfo] target(s) in 3m 33s
[0m[0m[1m[32m     Running[0m target/x86_64-unknown-linux-gnu/release/deps/rav1e-80fe1725405dddd1

running 392 tests
test api::test::flush_low_latency_scene_change_detection ... ok
test api::test::flush_low_latency_no_scene_change ... ok
test api::test::flush_reorder_no_scene_change ... ok
test api::test::flush_reorder_scene_change_detection ... ok
test api::test::flush_unlimited_low_latency_no_scene_change ... ok
test api::test::flush_unlimited_low_latency_scene_change_detection ... ok
test api::test::flush_unlimited_reorder_no_scene_change ... ok
test api::test::guess_frame_subtypes_assert ... ok
test api::test::large_width_assert ... ok
test api::test::flush_unlimited_reorder_scene_change_detection ... ok
test api::test::log_q_exp_overflow ... ok
test api::test::lookahead_size_properly_bounded_16 ... ok
test api::test::lookahead_size_properly_bounded_10 ... ok
test api::test::lookahead_size_properly_bounded_lowlatency_1 ... ok
test api::test::lookahead_size_properly_bounded_lowlatency_8 ... ok
test api::test::max_key_frame_interval_overflow ... ok
test api::test::minimum_frame_delay ... ok
test api::test::output_frameno_incremental_reorder_keyframe_at_0 ... ok
test api::test::lookahead_size_properly_bounded_8 ... ok
test api::test::output_frameno_incremental_reorder_keyframe_at_1 ... ok
test api::test::output_frameno_incremental_reorder_keyframe_at_2 ... ok
test api::test::output_frameno_incremental_reorder_keyframe_at_3 ... ok
test api::test::output_frameno_incremental_reorder_keyframe_at_4 ... ok
test api::test::output_frameno_incremental_reorder_minus_0 ... ok
test api::test::output_frameno_incremental_reorder_minus_1 ... ok
test api::test::output_frameno_incremental_reorder_minus_2 ... ok
test api::test::output_frameno_incremental_reorder_minus_3 ... ok
test api::test::output_frameno_incremental_reorder_minus_4 ... ok
test api::test::output_frameno_incremental_reorder_scene_change_at_0 ... ok
test api::test::output_frameno_incremental_reorder_scene_change_at_1 ... ok
test api::test::output_frameno_incremental_reorder_scene_change_at_2 ... ok
test api::test::output_frameno_incremental_reorder_scene_change_at_3 ... ok
test api::test::output_frameno_incremental_reorder_scene_change_at_4 ... ok
test api::test::output_frameno_low_latency_minus_0 ... ok
test api::test::output_frameno_low_latency_minus_1 ... ok
test api::test::output_frameno_no_scene_change_at_max_len_flash ... ok
test api::test::output_frameno_no_scene_change_at_short_flash_1 ... ok
test api::test::output_frameno_no_scene_change_at_multiple_flashes ... ok
test api::test::output_frameno_no_scene_change_at_short_flash_2 ... ok
test api::test::output_frameno_no_scene_change_at_short_flash_3 ... ok
test api::test::output_frameno_reorder_minus_1 ... ok
test api::test::output_frameno_reorder_minus_0 ... ok
test api::test::output_frameno_reorder_minus_2 ... ok
test api::test::output_frameno_reorder_minus_3 ... ok
test api::test::output_frameno_reorder_minus_4 ... ok
test api::test::output_frameno_reorder_scene_change_at_0 ... ok
test api::test::output_frameno_reorder_scene_change_at_1 ... ok
test api::test::output_frameno_reorder_scene_change_at_2 ... ok
test api::test::output_frameno_reorder_scene_change_at_3 ... ok
test api::test::output_frameno_reorder_scene_change_at_4 ... ok
test api::test::output_frameno_scene_change_past_max_len_flash ... ok
test api::test::pyramid_level_low_latency_minus_0 ... ok
test api::test::pyramid_level_low_latency_minus_1 ... ok
test api::test::pyramid_level_reorder_minus_0 ... ok
test api::test::pyramid_level_reorder_minus_1 ... ok
test api::test::pyramid_level_reorder_minus_2 ... ok
test api::test::pyramid_level_reorder_minus_3 ... ok
test api::test::pyramid_level_reorder_minus_4 ... ok
test api::test::pyramid_level_reorder_scene_change_at_0 ... ok
test api::test::pyramid_level_reorder_scene_change_at_1 ... ok
test api::test::pyramid_level_reorder_scene_change_at_2 ... ok
test api::test::pyramid_level_reorder_scene_change_at_3 ... ok
test api::test::rdo_lookahead_frames_overflow ... ok
test api::test::reservoir_max_overflow ... ok
test api::test::pyramid_level_reorder_scene_change_at_4 ... ok
test api::test::target_bitrate_overflow ... ok
test api::test::switch_frame_interval ... ok
test api::test::tile_cols_overflow ... ok
test api::test::time_base_den_divide_by_zero ... ok
test api::test::zero_frames ... ok
test api::test::zero_width ... ok
test asm::shared::predict::test::pred_matches_u8 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_0_0_avx2_dir_0 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_0_0_avx2_dir_1 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_0_0_avx2_dir_2 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_0_0_avx2_dir_3 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_0_0_avx2_dir_4 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_0_0_avx2_dir_5 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_0_0_avx2_dir_6 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_0_0_avx2_dir_7 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_0_avx2_dir_0 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_0_avx2_dir_1 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_0_avx2_dir_2 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_0_avx2_dir_3 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_0_avx2_dir_4 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_0_avx2_dir_5 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_0_avx2_dir_6 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_0_avx2_dir_7 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_1_avx2_dir_0 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_1_avx2_dir_1 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_1_avx2_dir_2 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_1_avx2_dir_3 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_1_avx2_dir_4 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_1_avx2_dir_5 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_1_avx2_dir_6 ... ok
test asm::x86::cdef::test::cdef_filter_block_dec_1_1_avx2_dir_7 ... ok
test asm::x86::dist::sse::test::weighted_sse_hbd_simd_large ... ok
test api::test::test_opaque_delivery ... ok
test asm::x86::dist::sse::test::weighted_sse_hbd_simd_random ... ok
test asm::x86::dist::sse::test::weighted_sse_hbd_simd_no_scaling ... ok
test asm::x86::dist::sse::test::weighted_sse_simd_large ... ok
test asm::x86::dist::sse::test::weighted_sse_simd_no_scaling ... ok
test asm::x86::dist::test::get_sad_128x128_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_128x128_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_128x128_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_128x64_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_128x64_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_16x16_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_16x16_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_16x16_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_16x32_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_16x32_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_16x4_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_16x4_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_16x64_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_16x64_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_16x8_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_16x8_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_32x16_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_32x16_bd_8_avx2 ... ok
test asm::x86::dist::sse::test::weighted_sse_simd_random ... ok
test asm::x86::dist::test::get_sad_32x32_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_32x32_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_32x32_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_32x64_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_32x64_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_32x8_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_4x16_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_32x8_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_4x16_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_4x4_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_4x4_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_4x8_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_4x8_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_64x128_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_64x128_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_64x16_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_64x16_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_64x32_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_64x32_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_64x64_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_64x64_bd_8_avx2 ... ok
test asm::x86::dist::test::get_sad_64x64_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_8x16_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_8x16_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_8x32_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_8x32_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_8x4_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_8x4_bd_8_sse2 ... ok
test asm::x86::dist::test::get_sad_8x8_bd_10_ssse3 ... ok
test asm::x86::dist::test::get_sad_8x8_bd_8_sse2 ... ok
test asm::x86::dist::test::get_satd_128x128_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_128x128_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_128x64_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_128x64_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_16x16_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_16x16_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_16x32_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_16x32_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_16x4_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_16x4_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_16x64_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_16x64_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_16x8_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_16x8_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_32x16_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_32x16_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_32x32_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_32x32_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_32x64_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_32x64_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_32x8_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_32x8_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_4x16_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_4x16_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_4x4_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_4x4_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_4x4_bd_8_sse4 ... ok
test asm::x86::dist::test::get_satd_4x8_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_4x8_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_64x128_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_64x16_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_64x16_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_64x128_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_64x32_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_64x32_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_64x64_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_64x64_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_8x16_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_8x16_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_8x32_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_8x32_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_8x4_bd_8_avx2 ... ok
test asm::x86::dist::test::get_satd_8x4_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_8x8_bd_10_avx2 ... ok
test asm::x86::dist::test::get_satd_8x8_bd_8_ssse3 ... ok
test asm::x86::dist::test::get_satd_8x8_bd_8_avx2 ... ok
test asm::x86::ec::test::update_cdf_4_sse2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_sharp_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_sharp_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_sharp_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_smooth_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_smooth_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_regular_smooth_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_regular_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_regular_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_regular_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_smooth_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_smooth_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_sharp_smooth_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_regular_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_regular_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_regular_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_sharp_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_sharp_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_8tap_smooth_sharp_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_prep_bilin_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_prep_bilin_bd_8_avx512icl ... ok
test asm::x86::mc::test::test_rav1e_prep_bilin_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_regular_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_regular_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_regular_sharp_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_regular_sharp_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_regular_smooth_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_regular_smooth_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_sharp_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_sharp_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_sharp_regular_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_sharp_regular_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_sharp_smooth_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_sharp_smooth_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_smooth_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_smooth_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_smooth_regular_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_smooth_regular_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_smooth_sharp_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_8tap_smooth_sharp_bd_8_ssse3 ... ok
test asm::x86::mc::test::test_rav1e_put_bilin_bd_8_avx2 ... ok
test asm::x86::mc::test::test_rav1e_put_bilin_bd_8_ssse3 ... ok
test asm::x86::quantize::test::dequantize_test ... FAILED
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_adst_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_adst_16x16_ssse3 ... ok
test asm::x86::transform::forward::test::test_forward_transform_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_dct_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_dct_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_flipadst_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_flipadst_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_16x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_16x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_16x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_16x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_4x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_4x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_4x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_4x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_4x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_4x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_8x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_8x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_8x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_8x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_8x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_adst_identity_8x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_adst_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_adst_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_16x64_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_16x64_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_32x64_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_32x64_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_64x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_64x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_64x32_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_64x32_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_64x64_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_dct_64x64_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_flipadst_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_flipadst_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_identity_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_dct_identity_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_adst_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_adst_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_dct_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_dct_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_flipadst_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_flipadst_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_16x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_16x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_16x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_16x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_4x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_4x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_4x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_4x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_4x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_4x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_8x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_8x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_8x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_8x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_8x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_flipadst_identity_8x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_16x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_16x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_16x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_16x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_4x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_4x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_4x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_4x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_4x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_4x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_8x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_8x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_8x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_8x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_8x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_adst_8x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_dct_16x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_dct_16x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_16x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_16x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_16x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_16x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_4x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_4x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_4x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_4x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_4x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_4x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_8x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_8x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_8x4_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_8x4_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_8x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_flipadst_8x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_16x32_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_16x32_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_32x16_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_32x16_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_32x32_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_32x32_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_32x8_avx2 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_32x8_ssse3 ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_8x32_avx2 ... ok
test cdef::rust::test::check_max_element ... ok
test context::partition_unit::test::cdf_map ... ok
test context::partition_unit::test::cfl_joint_sign ... ok
test asm::x86::transform::inverse::test::inv_txfm2d_add_identity_identity_8x32_ssse3 ... ok
test dist::test::get_sad_same_u8 ... ok
test dist::test::get_sad_same_u16 ... ok
test dist::test::get_satd_same_u8 ... ok
test ec::test::booleans ... ok
test ec::test::cdf ... ok
test ec::test::mixed ... ok
test encoder::test::check_partition_types_order ... ok
test dist::test::get_satd_same_u16 ... ok
test predict::test::pred_matches_u8 ... ok
test predict::test::pred_max ... ok
test quantize::test::gen_divu_table ... ok
test quantize::test::test_tx_log_scale ... ok
test rate::test::bexp64_vectors ... ok
test quantize::test::test_divu_pair ... ok
test rate::test::blog64_vectors ... ok
test rdo::estimate_rate_test ... ok
test tiling::plane_region::area_test ... ok
test tiling::plane_region::frame_block_offset ... ok
test tiling::tiler::test::from_target_tiles_422 ... ok
test tiling::tiler::test::test_tile_area ... ok
test tiling::tiler::test::test_tile_blocks_area ... ok
test tiling::tiler::test::test_tile_blocks_write ... ok
test tiling::tiler::test::test_tile_iter_len ... ok
test tiling::tiler::test::test_tile_motion_vectors_write ... ok
test tiling::tiler::test::test_tile_restoration_edges ... ok
test tiling::tiler::test::test_tile_restoration_write ... ok
test tiling::tiler::test::test_tile_write ... ok
test tiling::tiler::test::test_tiling_info_from_tile_count ... ok
test rate::test::blog64_bexp64_round_trip ... ok
test tiling::tiler::test::tile_log2_overflow ... ok
test transform::test::log_tx_ratios ... ok
test transform::test::roundtrips_u16 ... ok
test util::align::test::sanity_heap ... ok
test util::align::test::sanity_stack ... ok
test transform::test::roundtrips_u8 ... ok

failures:

---- asm::x86::quantize::test::dequantize_test stdout ----
thread 'asm::x86::quantize::test::dequantize_test' panicked at 'assertion failed: `(left == right)`

[1mDiff[0m [31m< left[0m / [32mright >[0m :
 [
     -22816,
     20280,
     -26168,
     -23800,
     15816,
     -7512,
     -26448,
     23280,
     2728,
     -6648,
     -21544,
     14528,
     -14120,
     -21480,
     32536,
     7816,
     -25216,
     22456,
     5696,
     18568,
     12816,
     28864,
     -19688,
     30408,
     30936,
     -20744,
     26072,
     25416,
     26432,
     2560,
     23456,
     30568,
     -15272,
     -4072,
     1792,
     3120,
     -8704,
     -20640,
     -10400,
     -24064,
     -27480,
     -9544,
     -29328,
     13160,
     19520,
     5112,
     32240,
     -12184,
     -4064,
     11120,
     -17952,
     23808,
     -25544,
     32280,
[31m<[0m[31m    -3276[0m[1;48;5;52;31m7[0m[31m,[0m
[32m>[0m[32m    -3276[0m[1;48;5;22;32m8[0m[32m,[0m
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
     0,
 ]

', src/asm/x86/quantize.rs:84:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    asm::x86::quantize::test::dequantize_test

test result: FAILED. 391 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

[0m[0m[1m[31merror[0m[1m:[0m test failed, to rerun pass '--lib'
```
