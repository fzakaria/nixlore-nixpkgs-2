From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: init at 25.5.1
Date: Thu, 03 Feb 2022 01:06:56 +0000
Message-ID: <157921.c1028507138@nixpkgs.nixlore.dev>
In-Reply-To: <157921@nixpkgs.nixlore.dev>
References: <157921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157921#issuecomment-1028507138
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However while itch gui run normally, trying to play a windows game results in an error even with wine installed.

I have posted a bug report here:

https://dale.itch.ovh/iK14K85TvgUh5BKFrGSZLSQx3lsnNGNRP9ItBYQh71awuHG1ebiXJT1LApe9FVQg

```
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> Message
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Dear itch app team, windows games do not run on NixOS even with wine installed

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> Log
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

February 3, 2022, 02:03:19 [INFO] itch 25.5.1 launching 'WolfQuest' (#29736)
February 3, 2022, 02:03:19 [DEBUG] Locking (/home/me/.config/itch/apps/wolfquest/.itch/runlock.json) for Launch
February 3, 2022, 02:03:19 [INFO] → Launching WolfQuest - https://eduweb.itch.io/wolfquest
February 3, 2022, 02:03:19 [INFO]    (/home/me/.config/itch/apps/wolfquest) is our install folder
February 3, 2022, 02:03:19 [DEBUG] No license agreement, continuing
February 3, 2022, 02:03:19 [DEBUG] Native platform: 64-bit Linux (native)
February 3, 2022, 02:03:19 [DEBUG] Looking for wine...
February 3, 2022, 02:03:19 [DEBUG] Found wine at: (/run/current-system/sw/bin/wine)
February 3, 2022, 02:03:19 [WARN] Could not refresh upload: itch.io API error (400): /uploads/1886057: you must buy this game to download
February 3, 2022, 02:03:19 [INFO] Passed:
February 3, 2022, 02:03:19 [INFO]   ☁ WolfQuest Anniversary Edition (Windows) :: 7.61 MiB :: #1886057
February 3, 2022, 02:03:19 [INFO]     Executable :: Windows all
February 3, 2022, 02:03:19 [INFO] • Not filtering, by request
February 3, 2022, 02:03:19 [INFO] ✓ Configured in 8.519639ms
February 3, 2022, 02:03:19 [INFO] • Seeking launch targets for host (64-bit Linux (native))
February 3, 2022, 02:03:19 [INFO] No app manifest.
February 3, 2022, 02:03:19 [INFO] Filtering verdict for host 64-bit Linux (native)
February 3, 2022, 02:03:19 [DEBUG] Filtering 1 candidates to os (linux), arch (amd64)
February 3, 2022, 02:03:19 [DEBUG] Reviewing (WolfQuest Anniversary Edition Setup.exe) flavor windows
February 3, 2022, 02:03:19 [DEBUG] Excluding (WolfQuest Anniversary Edition Setup.exe) - windows native, os filter is (linux)
February 3, 2022, 02:03:19 [DEBUG] Oh boy, we're on 64-bit Linux, let's filter some stuff
February 3, 2022, 02:03:19 [DEBUG] No native 64-bit Linux candidates, looking for jars
February 3, 2022, 02:03:19 [DEBUG] Sorted candidates: 
February 3, 2022, 02:03:19 [INFO] • Seeking launch targets for host (32-bit Windows (wrapper=/run/current-system/sw/bin/wine))
February 3, 2022, 02:03:19 [INFO] No app manifest.
February 3, 2022, 02:03:19 [INFO] Filtering verdict for host 32-bit Windows (wrapper=/run/current-system/sw/bin/wine)
February 3, 2022, 02:03:19 [DEBUG] Filtering 1 candidates to os (windows), arch ()
February 3, 2022, 02:03:19 [DEBUG] Reviewing (WolfQuest Anniversary Edition Setup.exe) flavor windows
February 3, 2022, 02:03:19 [INFO] (WolfQuest Anniversary Edition Setup.exe) Does not require elevation
February 3, 2022, 02:03:19 [INFO] Single target, picking it:
February 3, 2022, 02:03:19 [INFO] | (/home/me/.config/itch/apps/wolfquest/WolfQuest Anniversary Edition Setup.exe) (native)
|-- 7.61 MiB WolfQuest Anniversary Edition Setup.exe windows-386 win(gui)
|-- ↗ Will be launched as a native application
February 3, 2022, 02:03:19 [INFO] → Using strategy (native)
February 3, 2022, 02:03:19 [INFO]   target (/home/me/.config/itch/apps/wolfquest/WolfQuest Anniversary Edition Setup.exe)
February 3, 2022, 02:03:19 [INFO]   host (32-bit Windows (wrapper=/run/current-system/sw/bin/wine))
February 3, 2022, 02:03:19 [INFO] No manifest, no prereqs
February 3, 2022, 02:03:19 [INFO] • Determining dependencies for all (386) executables in (/home/me/.config/itch/apps/wolfquest)
February 3, 2022, 02:03:19 [INFO] Found built-in DLL, skipping prereqs for (kernel32.dll) (Windows system kernel)
February 3, 2022, 02:03:19 [INFO] Found built-in DLL, skipping prereqs for (user32.dll) (User objects)
February 3, 2022, 02:03:19 [INFO] Found built-in DLL, skipping prereqs for (oleaut32.dll) (Object management)
February 3, 2022, 02:03:19 [INFO] Found built-in DLL, skipping prereqs for (netapi32.dll) (Authentication security)
February 3, 2022, 02:03:19 [INFO] Found built-in DLL, skipping prereqs for (advapi32.dll) (HTTP authentication and credential management)
February 3, 2022, 02:03:19 [INFO] • Mapping (2) dependencies to prereqs:
February 3, 2022, 02:03:19 [INFO]  - (comctl32.dll)
February 3, 2022, 02:03:19 [INFO]  - (version.dll)
February 3, 2022, 02:03:19 [INFO] Fetching prereqs registry...
February 3, 2022, 02:03:19 [INFO] ✓ Fetched 25 entries in 321.554µs
February 3, 2022, 02:03:19 [INFO] Giving app temp dir (/home/me/.config/itch/apps/wolfquest/.itch/temp)
February 3, 2022, 02:03:19 [INFO] Environment variables passed: TEMP, TMP
February 3, 2022, 02:03:19 [INFO] Now running!
February 3, 2022, 02:03:24 [INFO] Exited!
February 3, 2022, 02:03:24 [WARN] Exit code 0x35 (53) for (WolfQuest Anniversary Edition Setup.exe)
February 3, 2022, 02:03:24 [ERROR] Had error: Exit code 0x35 (53) for (WolfQuest Anniversary Edition Setup.exe)
February 3, 2022, 02:03:24 [ERROR] → Standard error ================
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\setupapi.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\rpcrt4.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library rpcrt4.dll (which is needed by L"C:\\windows\\syswow64\\setupapi.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library setupapi.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library win32u.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library user32.dll (which is needed by L"C:\\windows\\syswow64\\shlwapi.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library shlwapi.dll (which is needed by L"C:\\windows\\syswow64\\shell32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\gdi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library win32u.dll (which is needed by L"C:\\windows\\syswow64\\gdi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library gdi32.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\setupapi.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\rpcrt4.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library rpcrt4.dll (which is needed by L"C:\\windows\\syswow64\\setupapi.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library setupapi.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library win32u.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library user32.dll (which is needed by L"C:\\windows\\syswow64\\shell32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library shell32.dll (which is needed by L"C:\\windows\\syswow64\\start.exe") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\gdi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library win32u.dll (which is needed by L"C:\\windows\\syswow64\\gdi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library gdi32.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\setupapi.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library sechost.dll (which is needed by L"C:\\windows\\syswow64\\advapi32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library advapi32.dll (which is needed by L"C:\\windows\\syswow64\\rpcrt4.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library rpcrt4.dll (which is needed by L"C:\\windows\\syswow64\\setupapi.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library setupapi.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library win32u.dll (which is needed by L"C:\\windows\\syswow64\\user32.dll") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:import_dll Library user32.dll (which is needed by L"C:\\windows\\syswow64\\start.exe") not found
February 3, 2022, 02:03:24 [ERROR]   0024:err:module:LdrInitializeThunk Importing dlls for L"C:\\windows\\syswow64\\start.exe" failed, status c0000135
February 3, 2022, 02:03:24 [ERROR] =================================
February 3, 2022, 02:03:24 [ERROR] → Standard output: empty
February 3, 2022, 02:03:24 [ERROR] Relaying launch failure.
February 3, 2022, 02:03:24 [DEBUG] rm -rf /home/me/.config/itch/apps/wolfquest/.itch/temp
February 3, 2022, 02:03:24 [DEBUG] Session ended normally!



Error stack:
Exit code 0x35 (53) for (WolfQuest Anniversary Edition Setup.exe)
github.com/itchio/butler/endpoints/launch/launchers/native.(*Launcher).Do.func1
	/builds/itchio/butler/endpoints/launch/launchers/native/native.go:259
github.com/itchio/butler/endpoints/launch/launchers/native.(*Launcher).Do
	/builds/itchio/butler/endpoints/launch/launchers/native/native.go:264
github.com/itchio/butler/endpoints/launch.Launch.func1
	/builds/itchio/butler/endpoints/launch/launch.go:273
github.com/itchio/butler/endpoints/launch.withInstallFolderLock
	/builds/itchio/butler/endpoints/launch/with_install_folder_lock.go:80
github.com/itchio/butler/endpoints/launch.Launch
	/builds/itchio/butler/endpoints/launch/launch.go:35
github.com/itchio/butler/butlerd/messages.(*LaunchType).Register.func1
	/builds/itchio/butler/butlerd/messages/messages.go:2866
github.com/itchio/butler/butlerd.(*Router).HandleRequest.func2
	/builds/itchio/butler/butlerd/router.go:306
github.com/itchio/butler/butlerd.(*Router).HandleRequest
	/builds/itchio/butler/butlerd/router.go:315
github.com/itchio/butler/butlerd.(*gatedHandler).HandleRequest
	/builds/itchio/butler/butlerd/butlerd.go:159
github.com/itchio/butler/butlerd/jsonrpc2.(*connImpl).handleIncomingMessage.func1
	/builds/itchio/butler/butlerd/jsonrpc2/jsonrpc2.go:250
runtime.goexit
	/usr/local/go/src/runtime/asm_amd64.s:1373
```
