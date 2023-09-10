From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman doesn't launch after login
Date: Sun, 10 Sep 2023 05:23:37 +0000
Message-ID: <254325.c1712718157@nixpkgs.nixlore.dev>
In-Reply-To: <254325@nixpkgs.nixlore.dev>
References: <254325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254325#issuecomment-1712718157
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the last few logs before crashing:
```
1694323316994 main info "RuntimeIPCAgent~started: Success"
1694323317188 main info "UpdateHandler~app-update-events - Received event",{"name":"checkForElectronVersionUpdated","namespace":"appUpdate"}
1694323317193 main info "windowManager: First requester booted successfully."
1694323317193 main info "windowManager~restoreWindows: Restoring requester windows"
1694323317193 main info "Main~AppEvents - Received booted event for process requester.Version undefined UI Version: undefined Desktop Platform Version: 10.15.0"
[3992:0910/105158.717347:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
1694323319472 main info "VersionDependencyService: Resetting UI version as user logged out/switched account"
1694323319472 main info "Main - model-events~user - (users, add) received"
1694323319800 main warn "AuthHandler~open: Current app is not default protocol client - Falling back to polling mechanism."
1694323352817 main info "Shell~init~loginUser: associating the user ","19163631"," with transit partition"
1694323352826 main info "userPartitionService~associateTransitPartition: ",{"partitionId":"a6d0ea81-167e-4ccb-a130-44d8df3ff8b9","context":{"namespace":"users","userId":"19163631","teamId":"3695125"}}
1694323352832 main info "userPartitionService: State of v8 partition system:"
1694323352835 main info "userPartitionService: List of partitions:",[{"partitionId":"a6d0ea81-167e-4ccb-a130-44d8df3ff8b9","namespace":"users","userId":"19163631","teamId":"3695125","lastUpdated":"2023-09-10T05:22:32.826Z"},{"partitionId":"9492782e-1695-43cb-baed-68ff698486cd","namespace":"scratchPad","userId":0,"teamId":0,"isDirty":false}]
1694323352835 main info "userPartitionService: users global meta:",{}
[3992:0910/105234.021568:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
1694323364447 main info "Main - model-events~user - (user, update) received"
1694323364448 main info "Main~reload: https://desktop.postman.com/?desktopVersion=10.15.0&userId=19163631&teamId=3695125"
1694323364650 main info "UpdateHandler~app-update-events - Received event",{"name":"checkForElectronVersionUpdated","namespace":"appUpdate"}
Error: ENOENT: no such file or directory, open '/home/getpsyched/.config/Postman/proxy/postman-proxy-ca.crt'
1694323364652 main error "Main~handleUncaughtError - Uncaught errors",{"errno":-2,"code":"ENOENT","syscall":"open","path":"/home/getpsyched/.config/Postman/proxy/postman-proxy-ca.crt","name":"Error","message":"ENOENT: no such file or directory, open '/home/getpsyched/.config/Postman/proxy/postman-proxy-ca.crt'","stack":"Error: ENOENT: no such file or directory, open '/home/getpsyched/.config/Postman/proxy/postman-proxy-ca.crt'"}
Main~handleUncaughtError - Uncaught errors [Error: ENOENT: no such file or directory, open '/home/getpsyched/.config/Postman/proxy/postman-proxy-ca.crt'] {
  errno: -2,
  code: 'ENOENT',
  syscall: 'open',
  path: '/home/getpsyched/.config/Postman/proxy/postman-proxy-ca.crt'
}
INTERCEPTOR CONNECTIVITY: Connecting to Interceptor Bridge
InterceptorBridge: Trying to connect Native App IPC~Interceptor Bridge
IPCClient ~ WindowHandler: New event is received { type: 'window-opened' }
```
