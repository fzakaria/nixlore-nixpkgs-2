From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: unable to login into epic game store
Date: Sun, 20 Mar 2022 17:17:16 +0000
Message-ID: <164997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164997
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When you start epic game store you're unable to login due to login button won't become available.

### Steps To Reproduce
Steps to reproduce the behavior:
1. rm -rf ~/.local/share/bottler
2. create new gaming bottle
3. install epic game store from installers
4. run epic game store

### Expected behavior
Be able to login.

### Screenshots
![image](https://user-images.githubusercontent.com/1482768/159174297-e1bcadc2-726f-4d2f-b05f-810284a91b0b.png)

### Additional context
```
(18:09:40) INFO Performing Bottles checks...
(18:09:40) INFO Dxvks found:
	 - dxvk-1.10

(18:09:40) INFO Vkd3ds found:
	 - vkd3d-proton-2.6

(18:09:40) INFO Nvapis found:
	 - dxvk-nvapi-v0.5.3

(18:09:40) INFO Runners found:
	 - sys-wine-7.0
	
	 - caffe-7.2

(18:09:40) INFO Temp path cleaned successfully!
(18:09:40) INFO Bottles found:
	 - epic-game-store

(18:09:40) INFO Bottles Started!
(18:09:41) INFO Setting Key: [discrete_gpu] to [True] for bottle: [epic-game-store]…
(18:09:41) INFO Setting Key: [pulseaudio_latency] to [True] for bottle: [epic-game-store]…
(18:09:41) WARNING Cannot find states.yml file for bottle: [epic-game-store]
(18:09:41) INFO Using WINE debug tool -- get_processes
(18:09:41) INFO Using WINE debug tool -- get_processes

(bottles:91912): Handy-CRITICAL **: 18:09:41.907: hdy_stackable_box_set_visible_child_name: assertion 'contains_child' failed
esync: up and running.
0034:err:wineboot:process_run_key Error running cmd L"C:\\windows\\system32\\winemenubuilder.exe -r" (2).
(18:09:43) INFO Launching an executable…
0150:err:wldap32:DllMain No libldap support, expect problems
0150:err:kerberos:kerberos_LsaApInitializePackage no Kerberos support, expect problems
0150:err:winediag:ntlm_check_version ntlm_auth was not found or is outdated. Make sure that ntlm_auth >= 3.0.25 is in your path. Usually, you can find it in the winbind package of your distribution.
0150:err:ntlm:ntlm_LsaApInitializePackage no NTLM support, expect problems
0150:err:combase:RoGetActivationFactory Failed to find library for L"Windows.UI.ViewManagement.UISettings"
0260:err:winediag:process_attach Failed to load libgnutls, secure connections will not be available.
0260:err:secur32:SECUR32_initSchannelSP no schannel support, expect problems
0260:err:kerberos:kerberos_LsaApInitializePackage no Kerberos support, expect problems
0260:err:winediag:ntlm_check_version ntlm_auth was not found or is outdated. Make sure that ntlm_auth >= 3.0.25 is in your path. Usually, you can find it in the winbind package of your distribution.
0260:err:ntlm:ntlm_LsaApInitializePackage no NTLM support, expect problems
0260:err:winediag:gnutls_process_attach failed to load libgnutls, no support for encryption
0260:err:winediag:process_attach failed to load libgnutls, no support for pfx import/export
02dc:err:winediag:process_attach Failed to load libgnutls, secure connections will not be available.
02dc:err:secur32:SECUR32_initSchannelSP no schannel support, expect problems
02dc:err:kerberos:kerberos_LsaApInitializePackage no Kerberos support, expect problems
02dc:err:winediag:ntlm_check_version ntlm_auth was not found or is outdated. Make sure that ntlm_auth >= 3.0.25 is in your path. Usually, you can find it in the winbind package of your distribution.
02dc:err:ntlm:ntlm_LsaApInitializePackage no NTLM support, expect problems
02dc:err:winediag:gnutls_process_attach failed to load libgnutls, no support for encryption
02dc:err:winediag:process_attach failed to load libgnutls, no support for pfx import/export
0318:err:winediag:process_attach Failed to load libgnutls, secure connections will not be available.
0318:err:secur32:SECUR32_initSchannelSP no schannel support, expect problems
0318:err:kerberos:kerberos_LsaApInitializePackage no Kerberos support, expect problems
0318:err:winediag:ntlm_check_version ntlm_auth was not found or is outdated. Make sure that ntlm_auth >= 3.0.25 is in your path. Usually, you can find it in the winbind package of your distribution.
0318:err:ntlm:ntlm_LsaApInitializePackage no NTLM support, expect problems
0318:err:winediag:gnutls_process_attach failed to load libgnutls, no support for encryption
0318:err:winediag:process_attach failed to load libgnutls, no support for pfx import/export
0320:err:winediag:process_attach Failed to load libgnutls, secure connections will not be available.
0320:err:secur32:SECUR32_initSchannelSP no schannel support, expect problems
0320:err:kerberos:kerberos_LsaApInitializePackage no Kerberos support, expect problems
0320:err:winediag:ntlm_check_version ntlm_auth was not found or is outdated. Make sure that ntlm_auth >= 3.0.25 is in your path. Usually, you can find it in the winbind package of your distribution.
0320:err:ntlm:ntlm_LsaApInitializePackage no NTLM support, expect problems
0320:err:winediag:gnutls_process_attach failed to load libgnutls, no support for encryption
0320:err:winediag:process_attach failed to load libgnutls, no support for pfx import/export
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
030c:err:bcrypt:key_asymmetric_create no encryption support
0304:err:esync:__esync_wait_objects Polling on fd 137 returned 0x20.
02f4:err:bcrypt:key_asymmetric_create no encryption support
02f4:err:bcrypt:key_asymmetric_create no encryption support
02f4:err:bcrypt:key_asymmetric_create no encryption support
```

### Notify maintainers
@psydvl 
@SCOTT-HAMILTON  
@bloomvdomino

### Metadata
```console
 ✘ asbachb@nixos-t14s  ~/dev/src/nix/nixpkgs   nixos-unstable ±  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.14, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
0304:err:esync:__esync_wait_objects Polling on fd 143 returned 0x20.
02c8:err:esync:__esync_wait_objects Polling on fd 134 returned 0x20.
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(asbachb): `""`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164997
