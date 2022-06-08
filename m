From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu: suddenly no image output
Date: Wed, 08 Jun 2022 15:01:32 +0000
Message-ID: <176915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176915
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I played a full hd video and my mouse cursor started moved at 1 pixel per second and after 3 second the screen was dark. The computer seem not to react to keyboard inputs anymore, so i can't switch to tty.

I can connect with ssh.

Similar to https://github.com/NixOS/nixpkgs/issues/170429

I have this issue the third time with this new GPU. One time the fan also run at max speed, so i was afraid it would overheat.

**Update**: It happened again 2 hours later when watching Youtube.

https://gist.github.com/davidak/925cae8bd54c9302d3bac1b25306a555

### Steps To Reproduce
Steps to reproduce the behavior:
1. play video
2. ???
3. black screen

### Expected behavior
Stable system

### Additional context

GPU: AMD RX 6600 XT

dmesg
```
[Wed Jun  8 15:55:30 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:37 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:38 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:38 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:39 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:39 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:39 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:39 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:39 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:39 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:40 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:40 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:40 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:40 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:41 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:41 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:41 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:41 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:42 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:42 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:42 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:42 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:42 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:42 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:43 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:43 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:43 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:43 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:45 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:45 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:45 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:46 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:46 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:47 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:47 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:47 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:47 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:47 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:48 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:48 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:48 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:48 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:48 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:48 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:49 2022] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, signaled seq=22025767, emitted seq=22025769
[Wed Jun  8 16:34:49 2022] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process chrome pid 2379 thread chrome:cs0 pid 2391
[Wed Jun  8 16:34:49 2022] amdgpu 0000:03:00.0: amdgpu: GPU reset begin!
[Wed Jun  8 16:34:52 2022] amdgpu 0000:03:00.0: amdgpu: Failed to disable gfxoff!
[Wed Jun  8 16:34:52 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:55 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:55 2022] [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
[Wed Jun  8 16:34:59 2022] amdgpu 0000:03:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring kiq_2.1.0 test failed (-110)
[Wed Jun  8 16:34:59 2022] [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* KGQ disable failed
[Wed Jun  8 16:34:59 2022] amdgpu 0000:03:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring kiq_2.1.0 test failed (-110)
[Wed Jun  8 16:34:59 2022] [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* KCQ disable failed
[Wed Jun  8 16:35:03 2022] amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command!
[Wed Jun  8 16:35:03 2022] amdgpu 0000:03:00.0: amdgpu: Failed to disable smu features.
[Wed Jun  8 16:35:03 2022] amdgpu 0000:03:00.0: amdgpu: Fail to disable dpm features!
[Wed Jun  8 16:35:03 2022] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <smu> failed -62
[Wed Jun  8 16:35:03 2022] [drm] free PSP TMR buffer
[Wed Jun  8 16:35:04 2022] [drm] psp gfx command DESTROY_TMR(0x7) failed and response status is (0x80000306)
[Wed Jun  8 16:35:04 2022] amdgpu 0000:03:00.0: amdgpu: MODE1 reset
[Wed Jun  8 16:35:04 2022] amdgpu 0000:03:00.0: amdgpu: GPU mode1 reset
[Wed Jun  8 16:35:04 2022] amdgpu 0000:03:00.0: amdgpu: GPU smu mode1 reset
[Wed Jun  8 16:35:07 2022] amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command!
[Wed Jun  8 16:35:07 2022] amdgpu 0000:03:00.0: amdgpu: GPU mode1 reset failed
[Wed Jun  8 16:35:07 2022] amdgpu 0000:03:00.0: amdgpu: ASIC reset failed with error, -62 for drm dev, 0000:03:00.0
[Wed Jun  8 16:35:17 2022] amdgpu 0000:03:00.0: amdgpu: GPU reset succeeded, trying to resume
[Wed Jun  8 16:35:17 2022] [drm] PCIE GART of 512M enabled (table at 0x0000008000000000).
[Wed Jun  8 16:35:17 2022] [drm] VRAM is lost due to GPU reset!
[Wed Jun  8 16:35:17 2022] [drm] PSP is resuming...
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode SMC(0x18) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000306)
[Wed Jun  8 16:35:18 2022] [drm] reserve 0xa00000 from 0x80ae000000 for PSP TMR
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command SETUP_TMR(0x5) failed and response status is (0xFFFF0008)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode SDMA0(0x0) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode CP_CE(0x8) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode CP_PFP(0x9) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode CP_ME(0xA) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode CP_MEC1(0xB) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode CP_MEC2(0xD) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode RLC_RESTORE_LIST_GPM_MEM(0x12) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode RLC_RESTORE_LIST_SRM_MEM(0x13) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode RLC_IRAM(0x14) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode RLC_DRAM(0x15) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode RLC_G(0x16) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:18 2022] [drm] failed to load ucode VCN(0x1C) 
[Wed Jun  8 16:35:18 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:19 2022] [drm] failed to load ucode DMCUB(0x22) 
[Wed Jun  8 16:35:19 2022] [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000203)
[Wed Jun  8 16:35:19 2022] amdgpu 0000:03:00.0: amdgpu: RAS: optional ras ta ucode is not available
[Wed Jun  8 16:35:19 2022] amdgpu 0000:03:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[Wed Jun  8 16:35:19 2022] amdgpu 0000:03:00.0: amdgpu: SMU is resuming...
[Wed Jun  8 16:35:19 2022] amdgpu 0000:03:00.0: amdgpu: smu driver if version = 0x0000000f, smu fw if version = 0x00000013, smu fw version = 0x003b2800 (59.40.0)
[Wed Jun  8 16:35:19 2022] amdgpu 0000:03:00.0: amdgpu: SMU driver if version not matched
[Wed Jun  8 16:35:22 2022] amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command!
[Wed Jun  8 16:35:22 2022] amdgpu 0000:03:00.0: amdgpu: Failed to SetDriverDramAddr!
[Wed Jun  8 16:35:22 2022] amdgpu 0000:03:00.0: amdgpu: Failed to setup smc hw!
[Wed Jun  8 16:35:22 2022] [drm:amdgpu_device_ip_resume_phase2 [amdgpu]] *ERROR* resume of IP block <smu> failed -62
[Wed Jun  8 16:35:22 2022] amdgpu 0000:03:00.0: amdgpu: GPU reset(2) failed
[Wed Jun  8 16:35:22 2022] snd_hda_intel 0000:03:00.1: refused to change power state from D3hot to D0
[Wed Jun  8 16:35:22 2022] snd_hda_intel 0000:03:00.1: CORB reset timeout#2, CORBRP = 65535
[Wed Jun  8 16:35:22 2022] amdgpu 0000:03:00.0: amdgpu: GPU reset end with ret = -62
[Wed Jun  8 16:35:32 2022] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, signaled seq=22025769, emitted seq=22025769
[Wed Jun  8 16:35:32 2022] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process chrome pid 2379 thread chrome:cs0 pid 2391
[Wed Jun  8 16:35:32 2022] amdgpu 0000:03:00.0: amdgpu: GPU reset begin!
[Wed Jun  8 16:38:26 2022] INFO: task InputThread:1375 blocked for more than 122 seconds.
[Wed Jun  8 16:38:26 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:38:26 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:38:26 2022] task:InputThread     state:D stack:    0 pid: 1375 ppid:  1331 flags:0x00004000
[Wed Jun  8 16:38:26 2022] Call Trace:
[Wed Jun  8 16:38:26 2022]  <TASK>
[Wed Jun  8 16:38:26 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:38:26 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:38:26 2022]  schedule_preempt_disabled+0xa/0x10
[Wed Jun  8 16:38:26 2022]  __mutex_lock.constprop.0+0x212/0x400
[Wed Jun  8 16:38:26 2022]  handle_cursor_update+0x194/0x320 [amdgpu]
[Wed Jun  8 16:38:26 2022]  drm_atomic_helper_async_commit+0x63/0xd0 [drm_kms_helper]
[Wed Jun  8 16:38:26 2022]  drm_atomic_helper_commit+0xe6/0x140 [drm_kms_helper]
[Wed Jun  8 16:38:26 2022]  drm_atomic_helper_update_plane+0xe9/0x140 [drm_kms_helper]
[Wed Jun  8 16:38:26 2022]  drm_mode_cursor_universal+0x128/0x240 [drm]
[Wed Jun  8 16:38:26 2022]  drm_mode_cursor_common+0xe9/0x210 [drm]
[Wed Jun  8 16:38:26 2022]  ? drm_mode_setplane+0x330/0x330 [drm]
[Wed Jun  8 16:38:26 2022]  drm_mode_cursor_ioctl+0x4b/0x70 [drm]
[Wed Jun  8 16:38:26 2022]  drm_ioctl_kernel+0xaa/0xf0 [drm]
[Wed Jun  8 16:38:26 2022]  drm_ioctl+0x21a/0x3d0 [drm]
[Wed Jun  8 16:38:26 2022]  ? drm_mode_setplane+0x330/0x330 [drm]
[Wed Jun  8 16:38:26 2022]  amdgpu_drm_ioctl+0x49/0x80 [amdgpu]
[Wed Jun  8 16:38:26 2022]  __x64_sys_ioctl+0x82/0xb0
[Wed Jun  8 16:38:26 2022]  do_syscall_64+0x3b/0x90
[Wed Jun  8 16:38:26 2022]  entry_SYSCALL_64_after_hwframe+0x44/0xae
[Wed Jun  8 16:38:26 2022] RIP: 0033:0x7f26a9673e37
[Wed Jun  8 16:38:26 2022] RSP: 002b:00007f266121a308 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
[Wed Jun  8 16:38:26 2022] RAX: ffffffffffffffda RBX: 00007f266121a340 RCX: 00007f26a9673e37
[Wed Jun  8 16:38:26 2022] RDX: 00007f266121a340 RSI: 00000000c01c64a3 RDI: 000000000000000f
[Wed Jun  8 16:38:26 2022] RBP: 00000000c01c64a3 R08: 000000000000078f R09: 0000000000000001
[Wed Jun  8 16:38:26 2022] R10: 0000000000000005 R11: 0000000000000246 R12: 0000000002927200
[Wed Jun  8 16:38:26 2022] R13: 000000000000000f R14: 00000000000003a5 R15: 00000000000003a5
[Wed Jun  8 16:38:26 2022]  </TASK>
[Wed Jun  8 16:38:26 2022] INFO: task ThreadPoolSingl:4250 blocked for more than 122 seconds.
[Wed Jun  8 16:38:26 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:38:26 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:38:26 2022] task:ThreadPoolSingl state:D stack:    0 pid: 4250 ppid:  2352 flags:0x00004002
[Wed Jun  8 16:38:26 2022] Call Trace:
[Wed Jun  8 16:38:26 2022]  <TASK>
[Wed Jun  8 16:38:26 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:38:26 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:38:26 2022]  schedule_timeout+0xfc/0x140
[Wed Jun  8 16:38:26 2022]  ? dma_fence_free+0x20/0x20
[Wed Jun  8 16:38:26 2022]  ? dma_fence_add_callback+0x66/0xd0
[Wed Jun  8 16:38:26 2022]  dma_fence_wait_any_timeout+0x20b/0x270
[Wed Jun  8 16:38:26 2022]  amdgpu_sa_bo_new+0x460/0x530 [amdgpu]
[Wed Jun  8 16:38:26 2022]  amdgpu_ib_get+0x3b/0x90 [amdgpu]
[Wed Jun  8 16:38:26 2022]  amdgpu_job_alloc_with_ib+0x53/0x80 [amdgpu]
[Wed Jun  8 16:38:26 2022]  amdgpu_vm_sdma_prepare+0x28/0x60 [amdgpu]
[Wed Jun  8 16:38:26 2022]  amdgpu_vm_bo_update_mapping+0x1ac/0x4b0 [amdgpu]
[Wed Jun  8 16:38:26 2022]  amdgpu_vm_clear_freed+0x109/0x250 [amdgpu]
[Wed Jun  8 16:38:26 2022]  amdgpu_gem_object_close+0x193/0x210 [amdgpu]
[Wed Jun  8 16:38:26 2022]  ? ttm_bo_release+0xef/0x300 [ttm]
[Wed Jun  8 16:38:26 2022]  drm_gem_object_release_handle+0x2b/0x80 [drm]
[Wed Jun  8 16:38:26 2022]  ? drm_gem_object_handle_put_unlocked+0xe0/0xe0 [drm]
[Wed Jun  8 16:38:26 2022]  idr_for_each+0x5e/0xd0
[Wed Jun  8 16:38:26 2022]  drm_gem_release+0x1c/0x30 [drm]
[Wed Jun  8 16:38:26 2022]  drm_file_free.part.0+0x213/0x2f0 [drm]
[Wed Jun  8 16:38:26 2022]  drm_release+0x65/0xd0 [drm]
[Wed Jun  8 16:38:26 2022]  __fput+0x8c/0x240
[Wed Jun  8 16:38:26 2022]  task_work_run+0x65/0xa0
[Wed Jun  8 16:38:26 2022]  do_exit+0x348/0xa50
[Wed Jun  8 16:38:26 2022]  do_group_exit+0x33/0xa0
[Wed Jun  8 16:38:26 2022]  get_signal+0x14a/0x910
[Wed Jun  8 16:38:26 2022]  arch_do_signal_or_restart+0xfd/0x730
[Wed Jun  8 16:38:26 2022]  ? __schedule+0x2e9/0x1420
[Wed Jun  8 16:38:26 2022]  ? __x64_sys_futex+0x73/0x1c0
[Wed Jun  8 16:38:26 2022]  ? __x64_sys_futex+0x73/0x1c0
[Wed Jun  8 16:38:26 2022]  exit_to_user_mode_prepare+0xf6/0x150
[Wed Jun  8 16:38:26 2022]  syscall_exit_to_user_mode+0x23/0x40
[Wed Jun  8 16:38:26 2022]  do_syscall_64+0x48/0x90
[Wed Jun  8 16:38:26 2022]  entry_SYSCALL_64_after_hwframe+0x44/0xae
[Wed Jun  8 16:38:26 2022] RIP: 0033:0x7f185bcebcb5
[Wed Jun  8 16:38:26 2022] RSP: 002b:00007f18191163a0 EFLAGS: 00000246 ORIG_RAX: 00000000000000ca
[Wed Jun  8 16:38:26 2022] RAX: fffffffffffffe00 RBX: 0000000000000000 RCX: 00007f185bcebcb5
[Wed Jun  8 16:38:26 2022] RDX: 0000000000000000 RSI: 0000000000000189 RDI: 00007f1819116568
[Wed Jun  8 16:38:26 2022] RBP: 0000000000000000 R08: 0000000000000000 R09: 00000000ffffffff
[Wed Jun  8 16:38:26 2022] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
[Wed Jun  8 16:38:26 2022] R13: 00007f1819116518 R14: 0000000000000000 R15: 00007f1819116568
[Wed Jun  8 16:38:26 2022]  </TASK>
[Wed Jun  8 16:38:26 2022] INFO: task signal-d:shlo1:58771 blocked for more than 122 seconds.
[Wed Jun  8 16:38:26 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:38:26 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:38:26 2022] task:signal-d:shlo1  state:D stack:    0 pid:58771 ppid: 58707 flags:0x00004002
[Wed Jun  8 16:38:26 2022] Call Trace:
[Wed Jun  8 16:38:26 2022]  <TASK>
[Wed Jun  8 16:38:26 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:38:26 2022]  ? memcg_slab_free_hook+0xc7/0x180
[Wed Jun  8 16:38:26 2022]  ? memcg_slab_free_hook+0xc7/0x180
[Wed Jun  8 16:38:26 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:38:26 2022]  schedule_preempt_disabled+0xa/0x10
[Wed Jun  8 16:38:26 2022]  __mutex_lock.constprop.0+0x212/0x400
[Wed Jun  8 16:38:26 2022]  ? memcg_slab_free_hook+0xc7/0x180
[Wed Jun  8 16:38:26 2022]  ? __fput+0xf7/0x240
[Wed Jun  8 16:38:26 2022]  drm_release+0x42/0xd0 [drm]
[Wed Jun  8 16:38:26 2022]  __fput+0x8c/0x240
[Wed Jun  8 16:38:26 2022]  task_work_run+0x65/0xa0
[Wed Jun  8 16:38:26 2022]  do_exit+0x348/0xa50
[Wed Jun  8 16:38:26 2022]  do_group_exit+0x33/0xa0
[Wed Jun  8 16:38:26 2022]  get_signal+0x14a/0x910
[Wed Jun  8 16:38:26 2022]  ? remove_vma+0x5b/0x70
[Wed Jun  8 16:38:26 2022]  arch_do_signal_or_restart+0xfd/0x730
[Wed Jun  8 16:38:26 2022]  ? __x64_sys_futex+0x73/0x1c0
[Wed Jun  8 16:38:26 2022]  ? __x64_sys_futex+0x73/0x1c0
[Wed Jun  8 16:38:26 2022]  exit_to_user_mode_prepare+0xf6/0x150
[Wed Jun  8 16:38:26 2022]  syscall_exit_to_user_mode+0x23/0x40
[Wed Jun  8 16:38:26 2022]  do_syscall_64+0x48/0x90
[Wed Jun  8 16:38:26 2022]  entry_SYSCALL_64_after_hwframe+0x44/0xae
[Wed Jun  8 16:38:26 2022] RIP: 0033:0x7fe63ae57cb5
[Wed Jun  8 16:38:26 2022] RSP: 002b:00007fe617d87550 EFLAGS: 00000246 ORIG_RAX: 00000000000000ca
[Wed Jun  8 16:38:26 2022] RAX: fffffffffffffe00 RBX: 0000000000000000 RCX: 00007fe63ae57cb5
[Wed Jun  8 16:38:26 2022] RDX: 0000000000000000 RSI: 0000000000000189 RDI: 000005ea002ef3dc
[Wed Jun  8 16:38:26 2022] RBP: 0000000000000000 R08: 0000000000000000 R09: 00000000ffffffff
[Wed Jun  8 16:38:26 2022] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000004
[Wed Jun  8 16:38:26 2022] R13: 000005ea002ef388 R14: 000000000000000d R15: 000005ea002ef3dc
[Wed Jun  8 16:38:26 2022]  </TASK>
[Wed Jun  8 16:38:26 2022] INFO: task kworker/2:1:59461 blocked for more than 122 seconds.
[Wed Jun  8 16:38:26 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:38:26 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:38:26 2022] task:kworker/2:1     state:D stack:    0 pid:59461 ppid:     2 flags:0x00004000
[Wed Jun  8 16:38:26 2022] Workqueue: events drm_sched_job_timedout [gpu_sched]
[Wed Jun  8 16:38:26 2022] Call Trace:
[Wed Jun  8 16:38:26 2022]  <TASK>
[Wed Jun  8 16:38:26 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:38:26 2022]  ? __switch_to_asm+0x42/0x70
[Wed Jun  8 16:38:26 2022]  ? finish_task_switch.isra.0+0xa7/0x290
[Wed Jun  8 16:38:26 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:38:26 2022]  schedule_timeout+0xfc/0x140
[Wed Jun  8 16:38:26 2022]  ? raw_spin_rq_lock_nested+0x12/0x60
[Wed Jun  8 16:38:26 2022]  ? task_rq_lock+0x45/0xf0
[Wed Jun  8 16:38:26 2022]  dma_fence_default_wait+0x1a4/0x240
[Wed Jun  8 16:38:26 2022]  ? dma_fence_free+0x20/0x20
[Wed Jun  8 16:38:26 2022]  dma_fence_wait_timeout+0xae/0xd0
[Wed Jun  8 16:38:26 2022]  drm_sched_stop+0x102/0x190 [gpu_sched]
[Wed Jun  8 16:38:26 2022]  amdgpu_device_gpu_recover.cold+0x9c8/0xa1a [amdgpu]
[Wed Jun  8 16:38:26 2022]  amdgpu_job_timedout+0x14f/0x170 [amdgpu]
[Wed Jun  8 16:38:26 2022]  drm_sched_job_timedout+0x74/0x100 [gpu_sched]
[Wed Jun  8 16:38:26 2022]  process_one_work+0x1f1/0x390
[Wed Jun  8 16:38:26 2022]  worker_thread+0x53/0x3e0
[Wed Jun  8 16:38:26 2022]  ? process_one_work+0x390/0x390
[Wed Jun  8 16:38:26 2022]  kthread+0x127/0x150
[Wed Jun  8 16:38:26 2022]  ? set_kthread_struct+0x40/0x40
[Wed Jun  8 16:38:26 2022]  ret_from_fork+0x22/0x30
[Wed Jun  8 16:38:26 2022]  </TASK>
[Wed Jun  8 16:40:29 2022] INFO: task InputThread:1375 blocked for more than 245 seconds.
[Wed Jun  8 16:40:29 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:40:29 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:40:29 2022] task:InputThread     state:D stack:    0 pid: 1375 ppid:  1331 flags:0x00004000
[Wed Jun  8 16:40:29 2022] Call Trace:
[Wed Jun  8 16:40:29 2022]  <TASK>
[Wed Jun  8 16:40:29 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:40:29 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:40:29 2022]  schedule_preempt_disabled+0xa/0x10
[Wed Jun  8 16:40:29 2022]  __mutex_lock.constprop.0+0x212/0x400
[Wed Jun  8 16:40:29 2022]  handle_cursor_update+0x194/0x320 [amdgpu]
[Wed Jun  8 16:40:29 2022]  drm_atomic_helper_async_commit+0x63/0xd0 [drm_kms_helper]
[Wed Jun  8 16:40:29 2022]  drm_atomic_helper_commit+0xe6/0x140 [drm_kms_helper]
[Wed Jun  8 16:40:29 2022]  drm_atomic_helper_update_plane+0xe9/0x140 [drm_kms_helper]
[Wed Jun  8 16:40:29 2022]  drm_mode_cursor_universal+0x128/0x240 [drm]
[Wed Jun  8 16:40:29 2022]  drm_mode_cursor_common+0xe9/0x210 [drm]
[Wed Jun  8 16:40:29 2022]  ? drm_mode_setplane+0x330/0x330 [drm]
[Wed Jun  8 16:40:29 2022]  drm_mode_cursor_ioctl+0x4b/0x70 [drm]
[Wed Jun  8 16:40:29 2022]  drm_ioctl_kernel+0xaa/0xf0 [drm]
[Wed Jun  8 16:40:29 2022]  drm_ioctl+0x21a/0x3d0 [drm]
[Wed Jun  8 16:40:29 2022]  ? drm_mode_setplane+0x330/0x330 [drm]
[Wed Jun  8 16:40:29 2022]  amdgpu_drm_ioctl+0x49/0x80 [amdgpu]
[Wed Jun  8 16:40:29 2022]  __x64_sys_ioctl+0x82/0xb0
[Wed Jun  8 16:40:29 2022]  do_syscall_64+0x3b/0x90
[Wed Jun  8 16:40:29 2022]  entry_SYSCALL_64_after_hwframe+0x44/0xae
[Wed Jun  8 16:40:29 2022] RIP: 0033:0x7f26a9673e37
[Wed Jun  8 16:40:29 2022] RSP: 002b:00007f266121a308 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
[Wed Jun  8 16:40:29 2022] RAX: ffffffffffffffda RBX: 00007f266121a340 RCX: 00007f26a9673e37
[Wed Jun  8 16:40:29 2022] RDX: 00007f266121a340 RSI: 00000000c01c64a3 RDI: 000000000000000f
[Wed Jun  8 16:40:29 2022] RBP: 00000000c01c64a3 R08: 000000000000078f R09: 0000000000000001
[Wed Jun  8 16:40:29 2022] R10: 0000000000000005 R11: 0000000000000246 R12: 0000000002927200
[Wed Jun  8 16:40:29 2022] R13: 000000000000000f R14: 00000000000003a5 R15: 00000000000003a5
[Wed Jun  8 16:40:29 2022]  </TASK>
[Wed Jun  8 16:40:29 2022] INFO: task ThreadPoolSingl:4250 blocked for more than 245 seconds.
[Wed Jun  8 16:40:29 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:40:29 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:40:29 2022] task:ThreadPoolSingl state:D stack:    0 pid: 4250 ppid:  2352 flags:0x00004002
[Wed Jun  8 16:40:29 2022] Call Trace:
[Wed Jun  8 16:40:29 2022]  <TASK>
[Wed Jun  8 16:40:29 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:40:29 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:40:29 2022]  schedule_timeout+0xfc/0x140
[Wed Jun  8 16:40:29 2022]  ? dma_fence_free+0x20/0x20
[Wed Jun  8 16:40:29 2022]  ? dma_fence_add_callback+0x66/0xd0
[Wed Jun  8 16:40:29 2022]  dma_fence_wait_any_timeout+0x20b/0x270
[Wed Jun  8 16:40:29 2022]  amdgpu_sa_bo_new+0x460/0x530 [amdgpu]
[Wed Jun  8 16:40:29 2022]  amdgpu_ib_get+0x3b/0x90 [amdgpu]
[Wed Jun  8 16:40:29 2022]  amdgpu_job_alloc_with_ib+0x53/0x80 [amdgpu]
[Wed Jun  8 16:40:29 2022]  amdgpu_vm_sdma_prepare+0x28/0x60 [amdgpu]
[Wed Jun  8 16:40:29 2022]  amdgpu_vm_bo_update_mapping+0x1ac/0x4b0 [amdgpu]
[Wed Jun  8 16:40:29 2022]  amdgpu_vm_clear_freed+0x109/0x250 [amdgpu]
[Wed Jun  8 16:40:29 2022]  amdgpu_gem_object_close+0x193/0x210 [amdgpu]
[Wed Jun  8 16:40:29 2022]  ? ttm_bo_release+0xef/0x300 [ttm]
[Wed Jun  8 16:40:29 2022]  drm_gem_object_release_handle+0x2b/0x80 [drm]
[Wed Jun  8 16:40:29 2022]  ? drm_gem_object_handle_put_unlocked+0xe0/0xe0 [drm]
[Wed Jun  8 16:40:29 2022]  idr_for_each+0x5e/0xd0
[Wed Jun  8 16:40:29 2022]  drm_gem_release+0x1c/0x30 [drm]
[Wed Jun  8 16:40:29 2022]  drm_file_free.part.0+0x213/0x2f0 [drm]
[Wed Jun  8 16:40:29 2022]  drm_release+0x65/0xd0 [drm]
[Wed Jun  8 16:40:29 2022]  __fput+0x8c/0x240
[Wed Jun  8 16:40:29 2022]  task_work_run+0x65/0xa0
[Wed Jun  8 16:40:29 2022]  do_exit+0x348/0xa50
[Wed Jun  8 16:40:29 2022]  do_group_exit+0x33/0xa0
[Wed Jun  8 16:40:29 2022]  get_signal+0x14a/0x910
[Wed Jun  8 16:40:29 2022]  arch_do_signal_or_restart+0xfd/0x730
[Wed Jun  8 16:40:29 2022]  ? __schedule+0x2e9/0x1420
[Wed Jun  8 16:40:29 2022]  ? __x64_sys_futex+0x73/0x1c0
[Wed Jun  8 16:40:29 2022]  ? __x64_sys_futex+0x73/0x1c0
[Wed Jun  8 16:40:29 2022]  exit_to_user_mode_prepare+0xf6/0x150
[Wed Jun  8 16:40:29 2022]  syscall_exit_to_user_mode+0x23/0x40
[Wed Jun  8 16:40:29 2022]  do_syscall_64+0x48/0x90
[Wed Jun  8 16:40:29 2022]  entry_SYSCALL_64_after_hwframe+0x44/0xae
[Wed Jun  8 16:40:29 2022] RIP: 0033:0x7f185bcebcb5
[Wed Jun  8 16:40:29 2022] RSP: 002b:00007f18191163a0 EFLAGS: 00000246 ORIG_RAX: 00000000000000ca
[Wed Jun  8 16:40:29 2022] RAX: fffffffffffffe00 RBX: 0000000000000000 RCX: 00007f185bcebcb5
[Wed Jun  8 16:40:29 2022] RDX: 0000000000000000 RSI: 0000000000000189 RDI: 00007f1819116568
[Wed Jun  8 16:40:29 2022] RBP: 0000000000000000 R08: 0000000000000000 R09: 00000000ffffffff
[Wed Jun  8 16:40:29 2022] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
[Wed Jun  8 16:40:29 2022] R13: 00007f1819116518 R14: 0000000000000000 R15: 00007f1819116568
[Wed Jun  8 16:40:29 2022]  </TASK>
[Wed Jun  8 16:40:29 2022] INFO: task steam:shlo0:7929 blocked for more than 122 seconds.
[Wed Jun  8 16:40:29 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:40:29 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:40:29 2022] task:steam:shlo0     state:D stack:    0 pid: 7929 ppid:  7671 flags:0x20004002
[Wed Jun  8 16:40:29 2022] Call Trace:
[Wed Jun  8 16:40:29 2022]  <TASK>
[Wed Jun  8 16:40:29 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:40:29 2022]  ? unix_gc+0x160/0x480
[Wed Jun  8 16:40:29 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:40:29 2022]  schedule_preempt_disabled+0xa/0x10
[Wed Jun  8 16:40:29 2022]  __mutex_lock.constprop.0+0x212/0x400
[Wed Jun  8 16:40:29 2022]  ? memcg_slab_free_hook+0xc7/0x180
[Wed Jun  8 16:40:29 2022]  ? __fput+0xf7/0x240
[Wed Jun  8 16:40:29 2022]  drm_release+0x42/0xd0 [drm]
[Wed Jun  8 16:40:29 2022]  __fput+0x8c/0x240
[Wed Jun  8 16:40:29 2022]  task_work_run+0x65/0xa0
[Wed Jun  8 16:40:29 2022]  do_exit+0x348/0xa50
[Wed Jun  8 16:40:29 2022]  do_group_exit+0x33/0xa0
[Wed Jun  8 16:40:29 2022]  get_signal+0x14a/0x910
[Wed Jun  8 16:40:29 2022]  ? arch_do_signal_or_restart+0x33/0x730
[Wed Jun  8 16:40:29 2022]  arch_do_signal_or_restart+0xfd/0x730
[Wed Jun  8 16:40:29 2022]  ? __ia32_sys_futex_time32+0x76/0x1c0
[Wed Jun  8 16:40:29 2022]  ? __ia32_sys_futex_time32+0x76/0x1c0
[Wed Jun  8 16:40:29 2022]  exit_to_user_mode_prepare+0xf6/0x150
[Wed Jun  8 16:40:29 2022]  syscall_exit_to_user_mode+0x23/0x40
[Wed Jun  8 16:40:29 2022]  do_int80_syscall_32+0x59/0xa0
[Wed Jun  8 16:40:29 2022]  entry_INT80_compat+0x85/0x8a
[Wed Jun  8 16:40:29 2022] RIP: 0023:0xf7fa35c9
[Wed Jun  8 16:40:29 2022] RSP: 002b:00000000ddafa060 EFLAGS: 00200286 ORIG_RAX: 00000000000000f0
[Wed Jun  8 16:40:29 2022] RAX: fffffffffffffe00 RBX: 00000000572853b8 RCX: 0000000000000189
[Wed Jun  8 16:40:29 2022] RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
[Wed Jun  8 16:40:29 2022] RBP: 00000000ffffffff R08: 0000000000000000 R09: 0000000000000000
[Wed Jun  8 16:40:29 2022] R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000000
[Wed Jun  8 16:40:29 2022] R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
[Wed Jun  8 16:40:29 2022]  </TASK>
[Wed Jun  8 16:40:29 2022] INFO: task signal-d:shlo1:58771 blocked for more than 245 seconds.
[Wed Jun  8 16:40:29 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:40:29 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:40:29 2022] task:signal-d:shlo1  state:D stack:    0 pid:58771 ppid: 58707 flags:0x00004002
[Wed Jun  8 16:40:29 2022] Call Trace:
[Wed Jun  8 16:40:29 2022]  <TASK>
[Wed Jun  8 16:40:29 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:40:29 2022]  ? memcg_slab_free_hook+0xc7/0x180
[Wed Jun  8 16:40:29 2022]  ? memcg_slab_free_hook+0xc7/0x180
[Wed Jun  8 16:40:29 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:40:29 2022]  schedule_preempt_disabled+0xa/0x10
[Wed Jun  8 16:40:29 2022]  __mutex_lock.constprop.0+0x212/0x400
[Wed Jun  8 16:40:29 2022]  ? memcg_slab_free_hook+0xc7/0x180
[Wed Jun  8 16:40:29 2022]  ? __fput+0xf7/0x240
[Wed Jun  8 16:40:29 2022]  drm_release+0x42/0xd0 [drm]
[Wed Jun  8 16:40:29 2022]  __fput+0x8c/0x240
[Wed Jun  8 16:40:29 2022]  task_work_run+0x65/0xa0
[Wed Jun  8 16:40:29 2022]  do_exit+0x348/0xa50
[Wed Jun  8 16:40:29 2022]  do_group_exit+0x33/0xa0
[Wed Jun  8 16:40:29 2022]  get_signal+0x14a/0x910
[Wed Jun  8 16:40:29 2022]  ? remove_vma+0x5b/0x70
[Wed Jun  8 16:40:29 2022]  arch_do_signal_or_restart+0xfd/0x730
[Wed Jun  8 16:40:29 2022]  ? __x64_sys_futex+0x73/0x1c0
[Wed Jun  8 16:40:29 2022]  ? __x64_sys_futex+0x73/0x1c0
[Wed Jun  8 16:40:29 2022]  exit_to_user_mode_prepare+0xf6/0x150
[Wed Jun  8 16:40:29 2022]  syscall_exit_to_user_mode+0x23/0x40
[Wed Jun  8 16:40:29 2022]  do_syscall_64+0x48/0x90
[Wed Jun  8 16:40:29 2022]  entry_SYSCALL_64_after_hwframe+0x44/0xae
[Wed Jun  8 16:40:29 2022] RIP: 0033:0x7fe63ae57cb5
[Wed Jun  8 16:40:29 2022] RSP: 002b:00007fe617d87550 EFLAGS: 00000246 ORIG_RAX: 00000000000000ca
[Wed Jun  8 16:40:29 2022] RAX: fffffffffffffe00 RBX: 0000000000000000 RCX: 00007fe63ae57cb5
[Wed Jun  8 16:40:29 2022] RDX: 0000000000000000 RSI: 0000000000000189 RDI: 000005ea002ef3dc
[Wed Jun  8 16:40:29 2022] RBP: 0000000000000000 R08: 0000000000000000 R09: 00000000ffffffff
[Wed Jun  8 16:40:29 2022] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000004
[Wed Jun  8 16:40:29 2022] R13: 000005ea002ef388 R14: 000000000000000d R15: 000005ea002ef3dc
[Wed Jun  8 16:40:29 2022]  </TASK>
[Wed Jun  8 16:40:29 2022] INFO: task kworker/2:1:59461 blocked for more than 245 seconds.
[Wed Jun  8 16:40:29 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:40:29 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:40:29 2022] task:kworker/2:1     state:D stack:    0 pid:59461 ppid:     2 flags:0x00004000
[Wed Jun  8 16:40:29 2022] Workqueue: events drm_sched_job_timedout [gpu_sched]
[Wed Jun  8 16:40:29 2022] Call Trace:
[Wed Jun  8 16:40:29 2022]  <TASK>
[Wed Jun  8 16:40:29 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:40:29 2022]  ? __switch_to_asm+0x42/0x70
[Wed Jun  8 16:40:29 2022]  ? finish_task_switch.isra.0+0xa7/0x290
[Wed Jun  8 16:40:29 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:40:29 2022]  schedule_timeout+0xfc/0x140
[Wed Jun  8 16:40:29 2022]  ? raw_spin_rq_lock_nested+0x12/0x60
[Wed Jun  8 16:40:29 2022]  ? task_rq_lock+0x45/0xf0
[Wed Jun  8 16:40:29 2022]  dma_fence_default_wait+0x1a4/0x240
[Wed Jun  8 16:40:29 2022]  ? dma_fence_free+0x20/0x20
[Wed Jun  8 16:40:29 2022]  dma_fence_wait_timeout+0xae/0xd0
[Wed Jun  8 16:40:29 2022]  drm_sched_stop+0x102/0x190 [gpu_sched]
[Wed Jun  8 16:40:29 2022]  amdgpu_device_gpu_recover.cold+0x9c8/0xa1a [amdgpu]
[Wed Jun  8 16:40:29 2022]  amdgpu_job_timedout+0x14f/0x170 [amdgpu]
[Wed Jun  8 16:40:29 2022]  drm_sched_job_timedout+0x74/0x100 [gpu_sched]
[Wed Jun  8 16:40:29 2022]  process_one_work+0x1f1/0x390
[Wed Jun  8 16:40:29 2022]  worker_thread+0x53/0x3e0
[Wed Jun  8 16:40:29 2022]  ? process_one_work+0x390/0x390
[Wed Jun  8 16:40:29 2022]  kthread+0x127/0x150
[Wed Jun  8 16:40:29 2022]  ? set_kthread_struct+0x40/0x40
[Wed Jun  8 16:40:29 2022]  ret_from_fork+0x22/0x30
[Wed Jun  8 16:40:29 2022]  </TASK>
[Wed Jun  8 16:42:32 2022] INFO: task InputThread:1375 blocked for more than 368 seconds.
[Wed Jun  8 16:42:32 2022]       Not tainted 5.15.41 #1-NixOS
[Wed Jun  8 16:42:32 2022] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Wed Jun  8 16:42:32 2022] task:InputThread     state:D stack:    0 pid: 1375 ppid:  1331 flags:0x00004000
[Wed Jun  8 16:42:32 2022] Call Trace:
[Wed Jun  8 16:42:32 2022]  <TASK>
[Wed Jun  8 16:42:32 2022]  __schedule+0x2e1/0x1420
[Wed Jun  8 16:42:32 2022]  schedule+0x44/0xa0
[Wed Jun  8 16:42:32 2022]  schedule_preempt_disabled+0xa/0x10
[Wed Jun  8 16:42:32 2022]  __mutex_lock.constprop.0+0x212/0x400
[Wed Jun  8 16:42:32 2022]  handle_cursor_update+0x194/0x320 [amdgpu]
[Wed Jun  8 16:42:32 2022]  drm_atomic_helper_async_commit+0x63/0xd0 [drm_kms_helper]
[Wed Jun  8 16:42:32 2022]  drm_atomic_helper_commit+0xe6/0x140 [drm_kms_helper]
[Wed Jun  8 16:42:32 2022]  drm_atomic_helper_update_plane+0xe9/0x140 [drm_kms_helper]
[Wed Jun  8 16:42:32 2022]  drm_mode_cursor_universal+0x128/0x240 [drm]
[Wed Jun  8 16:42:32 2022]  drm_mode_cursor_common+0xe9/0x210 [drm]
[Wed Jun  8 16:42:32 2022]  ? drm_mode_setplane+0x330/0x330 [drm]
[Wed Jun  8 16:42:32 2022]  drm_mode_cursor_ioctl+0x4b/0x70 [drm]
[Wed Jun  8 16:42:32 2022]  drm_ioctl_kernel+0xaa/0xf0 [drm]
[Wed Jun  8 16:42:32 2022]  drm_ioctl+0x21a/0x3d0 [drm]
[Wed Jun  8 16:42:32 2022]  ? drm_mode_setplane+0x330/0x330 [drm]
[Wed Jun  8 16:42:32 2022]  amdgpu_drm_ioctl+0x49/0x80 [amdgpu]
[Wed Jun  8 16:42:32 2022]  __x64_sys_ioctl+0x82/0xb0
[Wed Jun  8 16:42:32 2022]  do_syscall_64+0x3b/0x90
[Wed Jun  8 16:42:32 2022]  entry_SYSCALL_64_after_hwframe+0x44/0xae
[Wed Jun  8 16:42:32 2022] RIP: 0033:0x7f26a9673e37
[Wed Jun  8 16:42:32 2022] RSP: 002b:00007f266121a308 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
[Wed Jun  8 16:42:32 2022] RAX: ffffffffffffffda RBX: 00007f266121a340 RCX: 00007f26a9673e37
[Wed Jun  8 16:42:32 2022] RDX: 00007f266121a340 RSI: 00000000c01c64a3 RDI: 000000000000000f
[Wed Jun  8 16:42:32 2022] RBP: 00000000c01c64a3 R08: 000000000000078f R09: 0000000000000001
[Wed Jun  8 16:42:32 2022] R10: 0000000000000005 R11: 0000000000000246 R12: 0000000002927200
[Wed Jun  8 16:42:32 2022] R13: 000000000000000f R14: 00000000000003a5 R15: 00000000000003a5
[Wed Jun  8 16:42:32 2022]  </TASK>
```
### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.41, NixOS, 22.05 (Quokka), 22.05beta67.6efc186e607`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176915
